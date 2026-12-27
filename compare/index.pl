/*  Create the just-in-time indexes of SWI-Prolog when the data is loaded.

    XSB creates indexes while loading.  SWI-Prolog creates them when they
    are first needed, which is in the query.  compare.py runs each program
    once with orb_save_indexes/1 to find the indexes the query creates. The
    timed runs use orb_warm_indexes/1, which creates these at the end of
    load_dyn/1 and load_dync/1.  Not used by XSB.
*/

:- module(orb_index,
          [ orb_save_indexes/1,         % +File
            orb_warm_indexes/1          % +File
          ]).
:- use_module(library(prolog_wrap)).
:- use_module(library(dialect/xsb), []).

:- dynamic
    index/2,                            % Head, Arguments
    index_time/1.

%!  orb_save_indexes(+File)
%
%   Write the indexes that exist on the predicates of the program.
%   Programs that use :- export are modules, so consider all user modules.
%   Deep indexes are ignored.

orb_save_indexes(File) :-
    findall(index(Head, Args), realised(Head, Args), Indexes),
    setup_call_cleanup(
        open(File, write, Out, [encoding(utf8)]),
        forall(member(I, Indexes), format(Out, '~k.~n', [I])),
        close(Out)).

realised(M:Head, Args) :-
    current_module(M),
    module_property(M, class(user)),
    M \== orb_index,
    current_predicate(_, M:Head),
    \+ predicate_property(M:Head, imported_from(_)),
    \+ hook(Head),
    predicate_property(M:Head, indexed(List)),
    member(Index, List),
    get_dict(realised, Index, true),
    get_dict(position, Index, []),
    get_dict(arguments, Index, Args).

hook(prolog_file_type(_,_)).
hook(file_search_path(_,_)).
hook(message(_,_,_)).

%!  orb_warm_indexes(+File)
%
%   Arrange that loading data also creates the indexes in File.

orb_warm_indexes(File) :-
    setup_call_cleanup(
        open(File, read, In, [encoding(utf8)]),
        read_indexes(In),
        close(In)),
    % load_dyn/2 calls load_dyn/1 and load_dync/1 calls load_dync/2
    forall(member(Goal, [load_dyn(_), load_dync(_,_)]),
           wrap_predicate(xsb:Goal, orb_index, Wrapped,
                          ( Wrapped, orb_index:create_indexes ))),
    at_halt(write_time).

read_indexes(In) :-
    repeat,
    read(In, Term),
    (   Term == end_of_file
    ->  !
    ;   assertz(Term),
        fail
    ).

%   Look for a clause that does not exist. This does not run the predicate.  A program may load several
%   files, so skip the predicates that have no clauses yet and handle each
%   index once.

create_indexes :-
    statistics(cputime, T0),
    forall(( clause(index(Head, Args), true, Ref),
             predicate_property(Head, number_of_clauses(Count)),
             Count > 0
           ),
           ( erase(Ref),
             create_index(Head, Args)
           )),
    statistics(cputime, T1),
    T is T1-T0,
    assertz(index_time(T)).

create_index(M:Head, Args) :-
    functor(Head, Name, Arity),
    functor(Goal, Name, Arity),
    bind(Args, Goal),
    (   clause(M:Goal, _)
    ->  true
    ;   true
    ).

bind([], _).
bind([I|T], Goal) :-
    arg(I, Goal, '$orb no such constant'),
    bind(T, Goal).

write_time :-
    findall(T, index_time(T), Ts),
    sum_list(Ts, Time),
    (   Ts \== [],
        index(Head, Args)
    ->  format(user_error, 'orb_index: not created: ~p on ~p~n', [Head, Args])
    ;   true
    ),
    setup_call_cleanup(
        open('orb_index.txt', write, Out),
        format(Out, '~6f~n', [Time]),
        close(Out)).
