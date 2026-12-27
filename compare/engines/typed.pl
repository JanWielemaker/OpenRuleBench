%   Write programs for engines without compound terms that read facts from
%   a file: Souffle and Nemo.  Loaded by convert.pl.
%
%   Columns get the type `number` if all their constants are integers and
%   `symbol` otherwise.  Columns with compound terms, e.g., prov(X,Y), are
%   replaced by a column for each argument.

write_typed(E, Mode, Query, Out) :-
    (   negative_loop
    ->  format(user_error, 'orb_unsupported: negation is not stratified~n', []),
        halt(3)
    ;   true
    ),
    infer_types(Types),
    file_directory_name(Out, Dir),
    forall(( member(N/A-_, Types), has_fact(N, A) ),
           write_facts(E, N, A, Dir)),
    setup_call_cleanup(
        open(Out, write, S, [encoding(utf8)]),
        typed_program(E, Mode, Query, Types, S),
        close(S)).

%!  negative_loop
%
%   True if a predicate depends on its own negation

negative_loop :-
    needed(N, A),
    rule(N, A, _, B),
    body_goal(B, not(G)),
    functor(G, N2, A2),
    depends([N2/A2], [], All),
    memberchk(N/A, All),
    !.

depends([], All, All).
depends([H|T], Seen, All) :-
    (   memberchk(H, Seen)
    ->  depends(T, Seen, All)
    ;   H = N/A,
        findall(N2/A2, ( rule(N, A, _, B), body_goal(B, G0),
                         ( G0 = not(G) -> true ; G = G0 ),
                         functor(G, N2, A2) ), New),
        append(New, T, Agenda),
        depends(Agenda, [H|Seen], All)
    ).

%!  body_goal(+Body, -Goal) is nondet.
%
%   Negations are returned as not(Goal)

body_goal((A,B), G) :- !, ( body_goal(A, G) ; body_goal(B, G) ).
body_goal(tnot(A), not(A)) :- !.
body_goal(\+(A), not(A)) :- !.
body_goal(not(A), not(A)) :- !.
body_goal(true, _) :- !, fail.
body_goal(G, G).

%!  infer_types(-Types)
%
%   The type of a column is a variable shared with the columns it is joined
%   to or a term c(Name,Types).  Bind the variables that hold a non-integer
%   to `symbol` and the remainder to `number`.

infer_types(Types) :-
    findall(N/A-_, needed(N, A), Types),
    maplist(free_types, Types),
    findall(H-B, ( needed(N, A), rule(N, A, H, B) ), Rules),
    foldl(rule_types(Types), Rules, [], Symbols0),
    foldl(fact_types, Types, Symbols0, Symbols),
    maplist(symbol_type, Symbols),
    term_variables(Types, Rest),
    maplist(=(number), Rest).

free_types(_/A-T) :- length(T, A).

symbol_type(T) :- ( T = symbol -> true ; throw(type_conflict(T)) ).

rule_types(Types, H-B, S0, S) :-
    findall(H-B, true, [H1-B1]),        % fresh copy
    goal_types(H1, Types, [], Env, S0, S1),
    body_list(B1, Goals),
    goals_types(Goals, Types, Env, S1, S).

% Note: no yall lambda expressions as these copy the shared type variables

goals_types([], _, _, S, S).
goals_types([H|T], Types, Env0, S0, S) :-
    goal_types(H, Types, Env0, Env, S0, S1),
    goals_types(T, Types, Env, S1, S).

body_list((A,B), L) :- !, body_list(A, L1), body_list(B, L2), append(L1, L2, L).
body_list(true, []) :- !.
body_list(tnot(A), [A]) :- !.
body_list(not(A), [A]) :- !.
body_list(\+(A), [A]) :- !.
body_list(G, [G]).

goal_types(G, _, Env0, Env, S0, S) :-
    G =.. [Op,A,B],
    builtin(Op, 2),
    !,
    arg_type(A, T, Env0, Env1, S0, S1),
    arg_type(B, T, Env1, Env, S1, S).
goal_types(G, Types, Env0, Env, S0, S) :-
    functor(G, N, A),
    G =.. [_|Args],
    memberchk(N/A-Ts, Types),
    args_types(Args, Ts, Env0, Env, S0, S).

args_types([], [], Env, Env, S, S).
args_types([X|Xs], [T|Ts], Env0, Env, S0, S) :-
    arg_type(X, T, Env0, Env1, S0, S1),
    args_types(Xs, Ts, Env1, Env, S1, S).

arg_type(X, T, Env0, Env, S, S) :-
    var(X),
    !,
    (   member(Y-T0, Env0), Y == X
    ->  T = T0,
        Env = Env0
    ;   Env = [X-T|Env0]
    ).
arg_type(X, _, Env, Env, S, S) :-
    integer(X),
    !.
arg_type(X, T, Env, Env, S, [T|S]) :-
    atomic(X),
    !.
arg_type(X, c(N,Ts), Env0, Env, S0, S) :-
    X =.. [N|Args],
    same_length(Args, Ts),
    args_types(Args, Ts, Env0, Env, S0, S).

fact_types(N/A-Ts, S0, S) :-
    numbered(Ts, 1, ITs),
    fact_columns(ITs, N, A, S0, S).

numbered([], _, []).
numbered([H|T], I, [I-H|R]) :- I2 is I+1, numbered(T, I2, R).

fact_columns([], _, _, S, S).
fact_columns([I-T|R], N, A, S0, S) :-
    (   fact(N, A, F), arg(I, F, V), \+ integer(V)
    ->  S1 = [T|S0]
    ;   S1 = S0
    ),
    fact_columns(R, N, A, S1, S).

flat_types([], []).
flat_types([H|T], L) :-
    (   H = c(_, Ts)
    ->  flat_types(Ts, L1),
        flat_types(T, L2),
        append(L1, L2, L)
    ;   L = [H|L1],
        flat_types(T, L1)
    ).

%   flat_args(+Args, +Types, -Flat).  Binds variables to compound terms.

flat_args([], [], []).
flat_args([X|Xs], [T|Ts], L) :-
    (   T = c(N, As)
    ->  same_length(As, Ys),
        X =.. [N|Ys],
        flat_args(Ys, As, L1),
        flat_args(Xs, Ts, L2),
        append(L1, L2, L)
    ;   L = [X|L1],
        flat_args(Xs, Ts, L1)
    ).

/*  Output  */

write_facts(E, N, A, Dir) :-
    file_ext(E, Ext, Sep),
    format(atom(File), '~w/~w.~w', [Dir, N, Ext]),
    setup_call_cleanup(
        open(File, write, S, [encoding(utf8), buffer(full)]),
        forall(fact(N, A, F),
               ( F =.. [_|Args],
                 fact_args(Args, E, Sep, S),
                 nl(S)
               )),
        close(S)).

file_ext(souffle, facts, '\t').
file_ext(flowlog, facts, '\t').
file_ext(nemo,    csv,   ',').

fact_args([], _, _, _).
fact_args([H|T], E, Sep, S) :-
    fact_arg(E, H, S),
    (   T == []
    ->  true
    ;   write(S, Sep),
        fact_args(T, E, Sep, S)
    ).

fact_arg(nemo, X, S) :-
    \+ integer(X),
    !,
    term_to_text(X, A),
    atomic_list_concat(Parts, '"', A),
    atomic_list_concat(Parts, '""', Q),
    format(S, '"~w"', [Q]).
fact_arg(_, X, S) :-
    write(S, X).

term_to_text(X, A) :- format(atom(A), '~w', [X]).

typed_program(E, Mode, Query, Types, S) :-
    forall(member(N/A-T, Types),
           ( flat_types(T, FT),
             declare_typed(E, N, A, FT, S) )),
    forall(( needed(N, A), rule(N, A, H, B) ),
           typed_clause(E, Types, H, B, S)),
    functor(Query, QN, QA),
    Query =.. [_|QArgs],
    memberchk(QN/QA-QT, Types),
    Ans =.. [orb_ans|QArgs],
    flat_types(QT, FT),
    length(FT, FA),
    declare_typed(E, orb_ans, FA, FT, S),
    typed_clause(E, [orb_ans/QA-QT|Types], Ans, Query, S),
    typed_output(E, Mode, S).

declare_typed(E, N, A, Types, S) :-
    memberchk(E, [souffle, flowlog]),
    !,
    findall(D, ( nth1(I, Types, T), format(atom(D), 'a~d:~w', [I, T]) ), Ds),
    atomic_list_concat(Ds, ', ', Text),
    format(S, '.decl ~w(~w)~n', [N, Text]),
    (   has_fact(N, A)
    ->  (   E == flowlog
        ->  format(S, '.input ~w(IO="file", filename="~w.facts", \c
                       delimiter="\\t")~n', [N, N])
        ;   format(S, '.input ~w~n', [N])
        )
    ;   true
    ).
%   The copy avoids a bug in Nemo 0.10.1.  See nemo-import.rls

declare_typed(nemo, N, A, Types, S) :-
    (   has_fact(N, A)
    ->  maplist([T,F]>>(T == number -> F = int ; F = string), Types, Fs),
        atomic_list_concat(Fs, ',', Text),
        format(S, '@import ~w_in :- csv{resource="~w.csv", format=(~w)} .~n',
               [N, N, Text]),
        findall(V, ( between(1, A, I), format(atom(V), '?V~d', [I]) ), Vs),
        atomic_list_concat(Vs, ', ', VT),
        format(S, '~w(~w) :- ~w_in(~w).~n', [N, VT, N, VT])
    ;   true
    ).

typed_output(flowlog, check, S) :-
    !,
    format(S, '.output orb_ans(IO="file", filename="orb_raw.txt", \c
               delimiter=",")~n', []).
typed_output(E, time, S) :-
    memberchk(E, [souffle, flowlog]),
    !,
    format(S, '.printsize orb_ans~n', []).
typed_output(souffle, check, S) :-
    format(S, '.output orb_ans(IO=file, filename="orb_raw.txt", \c
               delimiter=",")~n', []).
typed_output(nemo, _, S) :-
    format(S, '@export orb_ans :- csv{resource="orb_raw.txt"} .~n', []).

typed_clause(E, Types, H, B, S) :-
    \+ \+ ( flat_goal(H, Types, FH),
            flat_body(B, Types, FB),
            name_variables(FH-FB),
            typed_goal(E, FH, S),
            (   FB == []
            ->  true
            ;   write(S, ' :- '),
                typed_goals(FB, E, S)
            ),
            write(S, '.\n')
          ).

flat_goal(G, Types, F) :-
    functor(G, N, A),
    G =.. [N|Args],
    (   memberchk(N/A-T, Types)
    ->  flat_args(Args, T, FArgs),
        F =.. [N|FArgs]
    ;   F = G
    ).

flat_body((A,B), Types, L) :- !,
    flat_body(A, Types, L1), flat_body(B, Types, L2), append(L1, L2, L).
flat_body(true, _, []) :- !.
flat_body(tnot(A), Types, [not(F)]) :- !, flat_goal(A, Types, F).
flat_body(not(A), Types, [not(F)]) :- !, flat_goal(A, Types, F).
flat_body(\+(A), Types, [not(F)]) :- !, flat_goal(A, Types, F).
flat_body(G, Types, [F]) :- flat_goal(G, Types, F).

typed_goals([H|T], E, S) :-
    typed_goal(E, H, S),
    (   T == []
    ->  true
    ;   write(S, ', '),
        typed_goals(T, E, S)
    ).

typed_goal(E, not(G), S) :-
    !,
    (   E == nemo -> write(S, ~) ; write(S, !) ),
    typed_goal(E, G, S).
typed_goal(E, G, S) :-
    G =.. [N|Args],
    write(S, N),
    write(S, '('),
    typed_args(Args, E, S),
    write(S, ')').

typed_args([], _, _).
typed_args([H|T], E, S) :-
    typed_arg(H, E, S),
    (   T == []
    ->  true
    ;   write(S, ', '),
        typed_args(T, E, S)
    ).

typed_arg('$VAR'('_'), _, S) :- !, write(S, '_').
typed_arg('$VAR'(N), nemo, S) :- !, format(S, '?V~w', [N]).
typed_arg('$VAR'(N), _, S) :- !, format(S, 'V~w', [N]).
typed_arg(X, _, S) :- integer(X), !, write(S, X).
typed_arg(X, _, S) :-
    term_to_text(X, A),
    atom_codes(A, Codes),
    write(S, '"'),
    forall(member(C, Codes), quoted_code(C, 0'", S)),
    write(S, '"').
