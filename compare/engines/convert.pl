%   Convert an OpenRuleBench program and data for XSB to another engine
%
%       swipl convert.pl -- ENGINE PROGRAM QUERY DATA MODE OUT
%
%   ENGINE   one of clingo, picat, ciao, yap, souffle, nemo,
%            flowlog, jena, drools
%   PROGRAM  file from <test>/xsb
%   QUERY    query term, e.g., tc(1,_)
%   DATA     file with facts or `-`
%   MODE     `time`: compute all answers; `check`: also write them
%   OUT      file to create
%
%   Only the rules the query depends on are used.  Thus all engines run the
%   same rules on the same facts.  Tables are taken from the XSB program and
%   indexes from the way the facts are called.

:- use_module(library(main)).
:- use_module(library(dialect/xsb)).
:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(library(yall)).
:- use_module(library(uri)).
:- use_module(library(filesex)).
:- include(typed).
:- include(java).

:- initialization(main, main).

:- dynamic
    rule/4,                             % Name, Arity, Head, Body
    fact_file/3,                        % Name, Arity, Fact
    tabled/2,
    called/3,                           % Name, Arity, Mode (list of + or -)
    needed/2.

main([Engine, Program, QueryText, Data, Mode, Out]) :-
    load_program(Program),
    (   Data == (-)
    ->  true
    ;   load_data(Data)
    ),
    term_to_atom(Query, QueryText),
    need(Query),
    modes(Query),
    (   memberchk(Engine, [souffle, flowlog, nemo])
    ->  write_typed(Engine, Mode, Query, Out)
    ;   memberchk(Engine, [jena, drools])
    ->  write_java(Engine, Mode, Query, Out)
    ;   setup_call_cleanup(
            open(Out, write, S, [encoding(utf8), buffer(full)]),
            write_program(Engine, Mode, Query, S),
            close(S))
    ).

read_clauses(File, Goal) :-
    setup_call_cleanup(
        open(File, read, In, [encoding(iso_latin_1)]),
        (   repeat,
            read_term(In, T, [module(xsb)]),
            (   T == end_of_file
            ->  !
            ;   \+ \+ call(Goal, T),
                fail
            )
        ),
        close(In)).

load_program(File) :-
    op(1050, fy, xsb:import),
    read_clauses(File, program_clause).

program_clause((:- D)) :-
    !,
    (   directive(D)
    ->  true
    ;   true
    ).
program_clause((H:-B)) :-
    !,
    functor(H, N, A),
    assertz(rule(N, A, H, B)).
program_clause(H) :-
    functor(H, N, A),
    assertz(rule(N, A, H, true)).

directive(table(Spec)) :- table_spec(Spec).

table_spec((A,B)) :- !, table_spec(A), table_spec(B).
table_spec(as(A,_)) :- !, table_spec(A).
table_spec(N/A) :- assertz(tabled(N, A)).

load_data(File) :-
    read_clauses(File, data_clause).

data_clause(H) :-
    functor(H, N, A),
    assertz(fact_file(N, A, H)).

%!  need(+Goal)
%
%   Find the predicates on which Goal depends.

need(V) :- var(V), !.
need((A,B)) :- !, need(A), need(B).
need(tnot(A)) :- !, need(A).
need(not(A)) :- !, need(A).
need(\+(A)) :- !, need(A).
need(G) :-
    functor(G, N, A),
    (   needed(N, A)
    ->  true
    ;   builtin(N, A)
    ->  true
    ;   assertz(needed(N, A)),
        forall(rule(N, A, _, B), need(B))
    ).

builtin(=, 2).
builtin(\=, 2).
builtin(==, 2).
builtin(\==, 2).
builtin(true, 0).

%   Predicates that are needed and only have facts, first the ones from
%   the data.  A predicate may have both facts and rules.

has_fact(N, A) :-
    needed(N, A),
    once(fact_file(N, A, _)).

fact(N, A, F) :- fact_file(N, A, F).

/*  Output  */

write_program(E, Mode, Query, S) :-
    prologue(E, S),
    forall(( needed(N,A), tabled(N,A) ), declare_table(E, N, A, S)),
    forall(needed(N,A), write_predicate(E, N, A, S)),
    epilogue(E, Mode, Query, S).

prologue(clingo, _).
prologue(picat, _).
prologue(yap, _).
prologue(ciao, S) :-
    format(S, ':- module(_, [main/0], [classic, tabling, indexer]).~n', []).

declare_table(clingo, _, _, _).
declare_table(picat, _, _, _).          % precedes the predicate
declare_table(yap, N, A, S) :-
    format(S, ':- table ~q/~d.~n', [N, A]).
declare_table(ciao, N, A, S) :-
    format(S, ':- table ~q/~d.~n', [N, A]).

write_predicate(E, N, A, S) :-
    findall(H-B, rule(N, A, H, B), Rules),
    (   has_fact(N, A)
    ->  HasFacts = true
    ;   HasFacts = false
    ),
    (   Rules == [], HasFacts == false
    ->  undefined_predicate(E, N, A, S)
    ;   (   forall(member(_-B, Rules), B == true)
        ->  declare_index(E, N, A, S)
        ;   true
        ),
        (   E == picat, tabled(N, A)
        ->  format(S, 'table~n', [])
        ;   true
        ),
        forall(( HasFacts == true, fact(N, A, F) ),
               write_clause(E, F, true, S)),
        forall(member(H-B, Rules), write_clause(E, H, B, S))
    ).

undefined_predicate(clingo, _, _, _) :- !.
undefined_predicate(E, N, A, S) :-      % XSB uses load_dyn: no clauses
    functor(H, N, A),
    write_clause(E, H, fail, S).

%   Index facts for the ways they are called.  SWI-Prolog and YAP find
%   these at runtime.

declare_index(picat, N, A, S) :-
    A > 0,
    !,
    index_modes(N, A, Modes0),
    (   Modes0 == []
    ->  length(Free, A),
        maplist(=(-), Free),
        Modes = [Free]
    ;   Modes = Modes0
    ),
    format(S, 'index', []),
    forall(member(Mode, Modes),
           ( atomic_list_concat(Mode, ',', Text),
             format(S, ' (~w)', [Text])
           )),
    nl(S).
declare_index(ciao, N, A, _) :-
    index_modes(N, A, Modes),
    Modes = [[+|_]],                    % default first argument indexing
    !.
declare_index(ciao, N, A, S) :-
    index_modes(N, A, Modes),
    Modes \== [],
    !,
    findall(T,
            ( member(Mode, Modes),
              maplist(ciao_mode, Mode, Args),
              atomic_list_concat(Args, ',', Text),
              format(atom(T), '~q(~w)', [N, Text])
            ), Ts),
    atomic_list_concat(Ts, ', ', Spec),
    format(S, ':- index ~w.~n', [Spec]).
declare_index(_, _, _, _).

ciao_mode(+, +).
ciao_mode(-, ?).

index_modes(N, A, Modes) :-
    findall(M, ( called(N, A, M), memberchk(+, M) ), Modes0),
    sort(Modes0, Modes).

%!  modes(+Goal)
%
%   Find the modes in which predicates are called if Goal is called and
%   bodies are executed left-to-right.

modes(Goal) :-
    goal_modes(Goal, []).

goal_modes((A,B), Bound) :-
    !,
    goal_modes(A, Bound),
    term_variables(A, Vars),
    append(Vars, Bound, Bound1),
    goal_modes(B, Bound1).
goal_modes(tnot(A), Bound) :- !, goal_modes(A, Bound).
goal_modes(not(A), Bound) :- !, goal_modes(A, Bound).
goal_modes(\+(A), Bound) :- !, goal_modes(A, Bound).
goal_modes(G, Bound) :-
    functor(G, N, A),
    (   builtin(N, A)
    ->  true
    ;   G =.. [_|Args],
        maplist(arg_mode(Bound), Args, Mode),
        (   called(N, A, Mode)
        ->  true
        ;   assertz(called(N, A, Mode)),
            forall(rule(N, A, H, B),
                   ( H =.. [_|HArgs],
                     bound_vars(HArgs, Mode, Vars),
                     goal_modes(B, Vars)
                   ))
        )
    ).

arg_mode(Bound, Arg, Mode) :-
    term_variables(Arg, Vars),
    (   forall(member(V, Vars), ( member(V2, Bound), V2 == V ))
    ->  Mode = (+)
    ;   Mode = (-)
    ).

bound_vars([], [], []).
bound_vars([H|T], [M|MT], Vars) :-
    (   M == (+)
    ->  term_variables(H, Vars, Vars1)
    ;   Vars = Vars1
    ),
    bound_vars(T, MT, Vars1).

write_clause(E, H, B, S) :-
    \+ \+ ( name_variables(H-B),
            term(E, head, H, S),
            (   B == true
            ->  true
            ;   write(S, ' :- '),
                body(E, B, S)
            ),
            write(S, '.\n')
          ).

name_variables(T) :-
    term_singletons(T, Singletons),
    maplist(=('$VAR'('_')), Singletons),
    numbervars(T, 0, _, [singletons(false)]).

body(E, (A,B), S) :-
    !,
    body(E, A, S),
    write(S, ', '),
    body(E, B, S).
body(E, tnot(A), S) :- !, negation(E, A, S).
body(E, not(A), S) :- !, negation(E, A, S).
body(E, \+(A), S) :- !, negation(E, A, S).
body(E, G, S) :-
    G =.. [Op,A,B],
    builtin(Op, 2),
    !,
    operator(E, Op, Name),
    term(E, body, A, S),
    format(S, ' ~w ', [Name]),
    term(E, body, B, S).
body(E, G, S) :-
    term(E, goal, G, S).

operator(clingo, \=,  '!=') :- !.
operator(clingo, \==, '!=') :- !.
operator(clingo, ==,  '=') :- !.
operator(picat,  \=,  '!=') :- !.
operator(picat,  \==, '!==') :- !.
operator(_, Op, Op).

negation(clingo, A, S) :- !, write(S, 'not '), body(clingo, A, S).
negation(picat, A, S) :- !, write(S, 'not '), body(picat, A, S).
negation(E, A, S) :- write(S, '\\+ '), body(E, A, S).

%   term(+Engine, +Where, +Term, +Stream)
%
%   Where is `head` (clause head), `goal` or `body` (argument of a goal)

term(_, _, '$VAR'(N), S) :-
    !,
    (   N == '_'
    ->  write(S, '_')
    ;   format(S, 'V~w', [N])
    ).
term(_, _, T, S) :-
    integer(T),
    !,
    write(S, T).
term(clingo, _, T, S) :-                % has no floats
    float(T),
    !,
    format(S, '"~w"', [T]).
term(yap, _, T, S) :-                   % writes 6 digits
    float(T),
    !,
    format(S, '\'~w\'', [T]).
term(_, _, T, S) :-
    float(T),
    !,
    write(S, T).
term(E, _, T, S) :-
    atom(T),
    !,
    constant(E, T, S).
term(E, Where, T, S) :-
    T =.. [N|Args],
    (   E == picat, Where == body
    ->  write(S, $)                     % is a term, not a function call
    ;   true
    ),
    constant(E, N, S),
    write(S, '('),
    (   Where == head
    ->  args(Args, E, head, S)
    ;   args(Args, E, body, S)
    ),
    write(S, ')').

args([], _, _, _).
args([H|T], E, Where, S) :-
    term(E, Where, H, S),
    (   T == []
    ->  true
    ;   write(S, ','),
        args(T, E, Where, S)
    ).

constant(_, A, S) :-
    plain(A),
    !,
    write(S, A).
constant(E, A, S) :-
    (   E == clingo
    ->  Q = 0'"
    ;   Q = 0'\'
    ),
    atom_codes(A, Codes),
    put_code(S, Q),
    forall(member(C, Codes), quoted_code(C, Q, S)),
    put_code(S, Q).

quoted_code(Q, Q, S) :- !, put_code(S, 0'\\), put_code(S, Q).
quoted_code(0'\\, _, S) :- !, write(S, '\\\\').
quoted_code(0'\n, _, S) :- !, write(S, '\\n').
quoted_code(C, _, S) :- put_code(S, C).

plain(A) :-
    atom_codes(A, [C|Cs]),
    C >= 0'a, C =< 0'z,
    forall(member(X, Cs), plain_code(X)),
    \+ reserved(A).

plain_code(X) :- X >= 0'a, X =< 0'z, !.
plain_code(X) :- X >= 0'A, X =< 0'Z, !.
plain_code(X) :- X >= 0'0, X =< 0'9, !.
plain_code(0'_).

reserved(not).
reserved(table).
reserved(index).
reserved(end).
reserved(import).
reserved(module).

epilogue(clingo, Mode, Query, S) :-
    write(S, '#show.\n'),
    (   Mode == check
    ->  \+ \+ ( numbervars(Query, 0, _),
                write(S, '#show '),
                term(clingo, body, Query, S),
                write(S, ' : '),
                term(clingo, body, Query, S),
                write(S, '.\n')
              )
    ;   true
    ).
epilogue(picat, Mode, Query, S) :-
    \+ \+ ( (   Mode == check
            ->  numbervars(Query, 0, _)
            ;   name_variables(Query)
            ),
            (   Mode == check
            ->  write(S, 'main :- Out = open("orb_answers.txt", write), ( '),
                term(picat, goal, Query, S),
                write(S, ', writeln(Out, '),
                term(picat, body, Query, S),
                write(S, '), fail ; true ), close(Out)')
            ;   write(S, 'main :- statistics(runtime, _), ( '),
                term(picat, goal, Query, S),
                write(S, ', fail ; true ), statistics(runtime, [_,T]), printf("orb_query_ms %w\\n", T)')
            ),
            write(S, ',\n  Done = open("orb_done.txt", write), writeln(Done, done), close(Done).\n')
          ).
epilogue(ciao, Mode, Query, S) :-
    write(S, 'main'),
    prolog_main(ciao, Mode, Query, S),
    write(S, '.\n').
epilogue(yap, Mode, Query, S) :-
    write(S, 'orb_main'),
    prolog_main(yap, Mode, Query, S),
    write(S, '.\n:- initialization((orb_main, halt)).\n').

prolog_main(E, Mode, Query, S) :-
    write(S, ' :- '),
    \+ \+ ( (   Mode == check
            ->  numbervars(Query, 0, _),
                write(S, 'open(\'orb_answers.txt\', write, Out), ( '),
                term(E, goal, Query, S),
                write(S, ', write(Out, '),
                term(E, goal, Query, S),
                write(S, '), nl(Out), fail ; true ), close(Out)')
            ;   name_variables(Query),
                write(S, 'statistics(runtime, _), ( '),
                term(E, goal, Query, S),
                write(S, ', fail ; true ), statistics(runtime, [_,T]), write(orb_query_ms), write(\' \'), write(T), nl')
            ),
            write(S, ',\n  open(\'orb_done.txt\', write, Done), write(Done, done), nl(Done), close(Done)')
          ).
