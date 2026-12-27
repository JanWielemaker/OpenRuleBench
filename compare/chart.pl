/*  Turn the results of compare.py and engines.py into SVG charts

    The chart is drawn by compare.pl of the SWI-Prolog benchmark suite
    (https://github.com/SWI-Prolog/bench.git), such that both look the
    same: a bar for each case and system with the time relative to the
    first system on a log scale and the geometric mean at the bottom.
*/

:- module(orb_chart, []).
:- use_module(library(main)).
:- use_module(library(apply)).
:- use_module(library(lists)).
:- use_module(library(pairs)).
:- use_module(library(option)).
:- use_module(library(csv)).
:- use_module(library(json)).
:- use_module(library(filesex)).
:- use_module(library(readutil)).
:- use_module(library(pcre)).
:- use_module(library(yall)).
:- use_module(library(error)).

:- initialization(main, main).

main(Argv) :-
    argv_options(Argv, Files, Options),
    (   Files == []
    ->  argv_usage(debug),
        halt(1)
    ;   chart(Files, Options)
    ).

opt_type(output,  output,  file(write)).
opt_type(o,       output,  file(write)).
opt_type(table,   table,   file(write)).
opt_type(t,       table,   file(write)).
opt_type(systems, systems, atom).
opt_type(metric,  metric,  oneof([process,total,load,query])).
opt_type(tests,   tests,   atom).
opt_type(min,     min,     number).
opt_type(max,     max,     number).
opt_type(sort,    sort,    oneof([suite,ratio])).
opt_type(bench,   bench,   directory).

opt_help(help(header),  " [option ...] results.json ...").
opt_help(output,  "SVG file to write (default `chart.svg`)").
opt_help(table,   "Also write the numbers as a Markdown table to FILE").
opt_help(systems, "Comma separated systems, the first is the base.  Systems \c
                   from a run using --tabling variant are called \c
                   xsb-variant and swi-variant (default: all, base swi)").
opt_help(metric,  "CPU time to compare: `process` (whole run, default) or, \c
                   for XSB and SWI-Prolog, `total` (load+query), `load` or \c
                   `query`").
opt_help(tests,   "Only cases that match this regular expression").
opt_help(min,     "Smallest ratio shown (default 0.25)").
opt_help(max,     "Largest ratio shown (default 8)").
opt_help(sort,    "Order of the cases (default `suite`)").
opt_help(bench,   "Directory of the SWI-Prolog benchmark suite (default \c
                   $SWIPL_BENCH or ~/src/swipl-devel/bench)").

opt_meta(output,  'FILE').
opt_meta(table,   'FILE').
opt_meta(systems, 'LIST').
opt_meta(tests,   'REGEX').
opt_meta(min,     'RATIO').
opt_meta(max,     'RATIO').

chart(Files, Options) :-
    load_bench(Options),
    maplist(read_results, Files, Results),
    append(Results, Runs),              % run(System, Label, Case-Result list)
    select_systems(Runs, Selected, Options),
    option(metric(Metric), Options, process),
    Selected = [run(_,_,BaseResults)|Others],
    pairs_keys(BaseResults, Cases0),
    include(all_have_case(Others), Cases0, Cases1),
    include(selected_case(Options), Cases1, Cases2),
    maplist(case_row(Selected, Metric), Cases2, Rows0),
    include(has_time, Rows0, Rows),
    (   Rows == []
    ->  existence_error(results, Metric)
    ;   true
    ),
    maplist([run(_,Label,_),Label]>>true, Selected, Labels),
    Hdr =.. [row,program|Labels],
    option(output(SVG), Options, 'chart.svg'),
    setup_call_cleanup(
        tmp_file_stream(CSV, Tmp, [extension(csv), encoding(utf8)]),
        ( csv_write_stream(Tmp, [Hdr|Rows], [separator(0'|)]),
          close(Tmp),
          compare:plot_(CSV, SVG, Options),
          (   option(table(MD), Options)
          ->  compare:table_(CSV, MD, Options)
          ;   true
          )
        ),
        delete_file(CSV)),
    set_source(SVG, Metric).

%   Only use cases that all systems tried, also if these failed.

all_have_case(Runs, Case) :-
    forall(member(run(_,_,Results), Runs),
           memberchk(Case-_, Results)).

load_bench(Options) :-
    (   option(bench(Dir), Options)
    ->  true
    ;   getenv('SWIPL_BENCH', Dir)
    ->  true
    ;   expand_file_name('~/src/swipl-devel/bench', [Dir])
    ),
    directory_file_path(Dir, 'compare.pl', File),
    load_files(File, [if(not_loaded), imports([])]).

%   compare.pl mentions its own programs.  Name ours instead.

set_source(SVG, Metric) :-
    read_file_to_string(SVG, Text0, [encoding(utf8)]),
    metric_text(Metric, What),
    format(string(New), 'OpenRuleBench, CPU time (~w).', [What]),
    Old = "Programs from https://github.com/SWI-Prolog/bench.git",
    atomic_list_concat(Parts, Old, Text0),
    atomic_list_concat(Parts, New, Text),
    setup_call_cleanup(
        open(SVG, write, Out, [encoding(utf8)]),
        write(Out, Text),
        close(Out)).

metric_text(process, 'whole run').
metric_text(total,   'load and query').
metric_text(load,    'load').
metric_text(query,   'query').

%!  read_results(+File, -Runs) is det.

read_results(File, Runs) :-
    setup_call_cleanup(
        open(File, read, In, [encoding(utf8)]),
        json_read_dict(In, Dict),
        close(In)),
    (   Dict.info.get('Tabling') == "variant"
    ->  Suffix = '-variant', LabelSuffix = ', variant tabling'
    ;   Suffix = '', LabelSuffix = ''
    ),
    dict_pairs(Dict.results, _, Cases0),
    sort_cases(Cases0, Cases),
    findall(S, ( member(_-Rs, Cases), get_dict(S, Rs, _), S \== check ),
            Systems0),
    sort(Systems0, Systems),
    findall(run(Name, Label, Results),
            ( member(S, Systems),
              atom_concat(S, Suffix, Name),
              system_label(S, Dict.info, Label0),
              atom_concat(Label0, LabelSuffix, Label),
              findall(Case-R, ( member(Case-Rs, Cases),
                                case_result(S, Rs, R) ), Results)
            ),
            Runs).

%   Group by test and program, smallest data first.

sort_cases(Cases0, Cases) :-
    map_list_to_pairs(case_key, Cases0, Keyed),
    keysort(Keyed, Sorted),
    maplist([_-C,C]>>true, Sorted, Cases).

case_key(Case-_, Key) :-
    atom_codes(Case, Codes),
    natural_key(Codes, Key).

natural_key([], []).
natural_key([H|T], [k(0,N)|Key]) :-
    code_type(H, digit),
    !,
    digits([H|T], Ds, Rest),
    number_codes(N, Ds),
    natural_key(Rest, Key).
natural_key([H|T], [k(1,H)|Key]) :-
    natural_key(T, Key).

digits([H|T], [H|Ds], Rest) :-
    code_type(H, digit),
    !,
    digits(T, Ds, Rest).
digits(Rest, [], Rest).

%   Result is a dict or, if the answers are wrong, `different`

case_result(System, Results, Result) :-
    get_dict(System, Results, Result0),
    (   Result0.status == "ok",
        wrong_answers(System, Results)
    ->  Result = different
    ;   Result = Result0
    ).

%   SWI-Prolog is the reference.  Of XSB, only compare.py has a check.

wrong_answers(System, Results) :-
    System \== swi,
    get_dict(check, Results, Check),
    get_dict(swi, Check, Ref),
    get_dict(System, Check, Res),
    get_dict(digest, Ref, D1),
    get_dict(digest, Res, D2),
    D1 \== D2.

system_label(System, Info, Label) :-
    system(System, Key, Name),
    !,
    (   get_dict(Key, Info, Text),
        re_matchsub("\\d+(\\.\\d+)+", Text, Sub)
    ->  format(atom(Label), '~w ~w', [Name, Sub.0])
    ;   Label = Name
    ).
system_label(System, _, System).

system(xsb,         'XSB',        'XSB').
system(swi,         'SWI-Prolog', 'SWI-Prolog').
system(yap,         yap,          'YAP').
system(ciao,        ciao,         'Ciao').
system(picat,       picat,        'Picat').
system(clingo,      clingo,       'clingo').
system(souffle,     souffle,      'Soufflé').
system('souffle-c', 'souffle-c',  'Soufflé (compiled)').
system(nemo,        nemo,         'Nemo').
system(flowlog,     flowlog,      'FlowLog').
system(jena,        jena,         'Jena').
system(drools,      drools,       'Drools').

select_systems(Runs, Selected, Options) :-
    option(systems(Atom), Options),
    !,
    atomic_list_concat(Names, ',', Atom),
    maplist(find_run(Runs), Names, Selected).
select_systems(Runs, [Base|Rest], _) :-
    selectchk(run(swi,L,R), Runs, Rest),
    !,
    Base = run(swi,L,R).
select_systems(Runs, Runs, _).

find_run(Runs, Name, Run) :-
    Run = run(Name,_,_),
    (   memberchk(Run, Runs)
    ->  true
    ;   existence_error(system, Name)
    ).

selected_case(Options, Case) :-
    (   option(tests(Regex), Options)
    ->  re_match(Regex, Case)
    ;   true
    ).

case_row(Runs, Metric, Case, Row) :-
    maplist(run_time(Metric, Case), Runs, Cells),
    case_label(Case, Label),
    Row =.. [row,Label|Cells].

case_label(Case, Label) :-
    atomic_list_concat([Test|Parts], /, Case),
    (   short_test(Test, Short)
    ->  atomic_list_concat([Short|Parts], /, Label)
    ;   Label = Case
    ).

short_test('large-joins',            joins).
short_test('stratified-negation',    neg).
short_test('nonstratified-negation', wfs).
short_test('compound-terms',         terms).

has_time(Row) :-
    arg(I, Row, T),
    I > 1,
    number(T),
    !.

%   A time or an atom that explains why there is none.

run_time(Metric, Case, run(_,_,Results), Cell) :-
    memberchk(Case-Result, Results),
    result_cell(Result, Metric, Cell).

result_cell(different, _, 'different answers') :- !.
result_cell(Result, Metric, Cell) :-
    Result.status == "ok",
    !,
    metric_key(Metric, Key),
    (   Time = Result.get(Key),
        number(Time)
    ->  (   floor(Metric, Floor),
            Time < Floor
        ->  Cell = 'too short to compare'
        ;   Cell = Time
        )
    ;   Cell = 'not measured'
    ).
result_cell(Result, _, Cell) :-
    (   status_text(Result.status, Cell)
    ->  true
    ;   Cell = Result.status
    ).

%   As --floor of compare.py.  Note that the query time may even be
%   negative, as the programs in `indexing` compute it by subtracting two
%   measurements.

floor(process, 0) :- !.                 % measured by the OS
floor(_, 0.02).

metric_key(process, process_cpu).
metric_key(total,   total_cpu).
metric_key(load,    load_cpu).
metric_key(query,   query_cpu).

status_text("unsupported", 'not supported').
status_text("memory",      'out of memory').
