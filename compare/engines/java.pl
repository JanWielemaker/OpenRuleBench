%   Write programs for the Java engines: Jena and Drools.  Loaded by
%   convert.pl.  Uses the types and flattening from typed.pl for Drools.

write_java(E, Mode, Query, Out) :-
    (   negative_loop
    ->  format(user_error, 'orb_unsupported: negation is not stratified~n', []),
        halt(3)
    ;   true
    ),
    file_directory_name(Out, Dir),
    setup_call_cleanup(
        open(Out, write, S, [encoding(utf8)]),
        java_program(E, Mode, Query, Dir, S),
        close(S)).

java_program(drools, _, Query, Dir, S) :- drools_program(Query, Dir, S).
java_program(jena,   _, Query, Dir, S) :- jena_program(Query, Dir, S).

%!  stratum(+Name, +Arity, -Stratum)
%
%   Number of negations below a predicate.

stratum(N, A, Stratum) :-
    depends([N/A], [], All),
    findall(S1,
            ( member(N1/A1, All),
              rule(N1, A1, _, B),
              body_goal(B, not(G)),
              functor(G, N2, A2),
              stratum(N2, A2, S0),
              S1 is S0+1
            ), Ss),
    max_list([0|Ss], Stratum).

/*  Drools

    Each predicate is a Java class.  Rules insert facts.  The working memory
    uses equality, which makes it a set.  Rules for lower strata have a
    higher priority (salience).
*/

drools_program(Query, Dir, S) :-
    infer_types(Types0),
    functor(Query, QN, QA),
    Query =.. [_|QArgs],
    memberchk(QN/QA-QT, Types0),
    Ans =.. [orb_ans|QArgs],
    Types = [orb_ans/QA-QT|Types0],
    forall(( member(N/A-_, Types0), has_fact(N, A) ),
           write_facts(souffle, N, A, Dir)),
    directory_file_path(Dir, 'Facts.java', JFile),
    setup_call_cleanup(
        open(JFile, write, J, [encoding(utf8)]),
        java_classes(Types, J),
        close(J)),
    format(S, 'package orb;~n', []),
    stratum(QN, QA, QStratum),
    AnsPrio is -(QStratum+1),
    State = count(0),
    forall(( needed(N, A), rule(N, A, H, B) ),
           ( stratum(N, A, Stratum),
             Prio is -Stratum,
             drools_rule(State, Types, Prio, H, B, S)
           )),
    drools_rule(State, Types, AnsPrio, Ans, Query, S).

java_classes(Types, S) :-
    format(S, 'package orb;~n~npublic class Facts {~n', []),
    findall(Text,
            ( member(N/A-_, Types), has_fact(N, A),
              format(atom(Text), '"~w"', [N])
            ), Names),
    atomic_list_concat(Names, ', ', NameText),
    format(S, '  public static final String[] FILES = {~w};~n', [NameText]),
    format(S, '  public static Object create(String name, String[] f) {~n\c
               \x20   switch(name) {~n', []),
    forall(( member(N/A-T, Types), has_fact(N, A) ),
           ( flat_types(T, FT),
             findall(X, ( nth0(I, FT, Ty), java_parse(Ty, I, X) ), Xs),
             atomic_list_concat(Xs, ', ', Args),
             format(S, '      case "~w": return new P_~w(~w);~n', [N, N, Args])
           )),
    format(S, '      default: throw new RuntimeException(name);~n    }~n  }~n}~n',
           []),
    forall(member(N/_-T, Types),
           ( flat_types(T, FT),
             java_class(N, FT, S)
           )).

java_parse(number, I, X) :- format(atom(X), 'Integer.parseInt(f[~d])', [I]).
java_parse(symbol, I, X) :- format(atom(X), 'f[~d]', [I]).

java_type(number, int).
java_type(symbol, 'String').

%   The classes must be public, so each needs its own file.  build.sh splits
%   the output at the //CLASS lines.

java_class(N, Types, S) :-
    class_name(N, C),
    findall(I-T, ( nth1(I, Types, T0), java_type(T0, T) ), ITs),
    findall(X, ( member(I-T, ITs), format(atom(X), '~w a~d', [T, I]) ), Ps),
    atomic_list_concat(Ps, ', ', Params),
    format(S, '~n//CLASS ~w~npackage orb;~npublic final class ~w {~n', [C, C]),
    forall(member(I-T, ITs),
           format(S, '  private final ~w a~d;~n\c
                      \x20 public ~w getA~d() { return a~d; }~n',
                  [T, I, T, I, I])),
    format(S, '  public ~w(~w) {', [C, Params]),
    forall(member(I-_, ITs), format(S, ' this.a~d = a~d;', [I, I])),
    format(S, ' }~n  @Override public int hashCode() {~n    int h = 17;~n', []),
    forall(member(I-T, ITs),
           (   T == int
           ->  format(S, '    h = 31*h + a~d;~n', [I])
           ;   format(S, '    h = 31*h + a~d.hashCode();~n', [I])
           )),
    format(S, '    return h ^ (h >>> 15);~n  }~n\c
               \x20 @Override public boolean equals(Object o) {~n\c
               \x20   return o instanceof ~w x', [C]),
    forall(member(I-T, ITs),
           (   T == int
           ->  format(S, ' && a~d == x.a~d', [I, I])
           ;   format(S, ' && a~d.equals(x.a~d)', [I, I])
           )),
    format(S, ';~n  }~n  @Override public String toString() {~n    return ""', []),
    forall(member(I-_, ITs),
           (   I == 1
           ->  format(S, ' + a1', [])
           ;   format(S, ' + "," + a~d', [I])
           )),
    format(S, ';~n  }~n}~n', []).

class_name(N, C) :- atom_concat('P_', N, C).

drools_rule(State, Types, Prio, H, B, S) :-
    arg(1, State, I0), I is I0+1, nb_setarg(1, State, I),
    \+ \+ ( flat_goal(H, Types, FH),
            flat_body(B, Types, FB0),
            unify_equal(FB0, FB),
            numbervars(FH-FB, 0, _),
            format(S, '~nrule "r~d" salience ~d when~n', [I, Prio]),
            foldl(drools_goal(S), FB, [], _),
            FH =.. [N|Args],
            format(S, 'then~n  insert(new P_~w(', [N]),
            forall(nth1(J, Args, X),
                   ( ( J > 1 -> write(S, ', ') ; true ),
                     drools_value(X, S)
                   )),
            format(S, '));~nend~n', [])
          ).

%   Execute A=B

unify_equal([], []).
unify_equal([A=A|T0], T) :- !, unify_equal(T0, T).
unify_equal([H|T0], [H|T]) :- unify_equal(T0, T).

drools_goal(S, not(G), Bound, Bound) :-
    !,
    write(S, '  not '),
    drools_pattern(G, S, Bound, _).
drools_goal(S, G, Bound, Bound) :-
    G =.. [Op,A,B],
    memberchk(Op-JOp, [(\=)-'!=', (\==)-'!=', (==)-'==']),
    !,
    write(S, '  eval('), drools_value(A, S),
    format(S, ' ~w ', [JOp]), drools_value(B, S), write(S, ')\n').
drools_goal(S, G, Bound0, Bound) :-
    write(S, '  '),
    drools_pattern(G, S, Bound0, Bound).

drools_pattern(G, S, Bound0, Bound) :-
    G =.. [N|Args],
    format(S, 'P_~w(', [N]),
    drools_args(Args, 1, S, Bound0, Bound),
    write(S, ')\n').

drools_args([], _, _, Bound, Bound).
drools_args([H|T], I, S, Bound0, Bound) :-
    ( I > 1 -> write(S, ', ') ; true ),
    (   H = '$VAR'(V),
        \+ memberchk(V, Bound0)
    ->  format(S, '$V~d : a~d', [V, I]),
        Bound1 = [V|Bound0]
    ;   format(S, 'a~d == ', [I]),
        drools_value(H, S),
        Bound1 = Bound0
    ),
    I2 is I+1,
    drools_args(T, I2, S, Bound1, Bound).

drools_value('$VAR'(V), S) :- !, format(S, '$V~d', [V]).
drools_value(X, S) :- typed_arg(X, drools, S).

/*  Jena

    Facts are RDF triples.  With prefixes omitted:

      p(X)         (X p true)
      p(X,Y)       (X p Y)
      p(X,Y,Z)     (X Y Z) if p only has facts and Y is a constant in all
                   calls
      p(X,Y,...)   if p only has facts: (F p1 X), (F p2 Y), ... where F is a
                   blank node
                   if p has rules: (X p args(Y,...))

    All constants are URIs.  Rules are backward rules, tabled as in the XSB
    program.
*/

jena_program(Query, Dir, S) :-
    infer_types(Types),
    forall(( needed(N, A), has_fact(N, A) ),
           ( jena_layout(N, A, Layout),
             jena_facts(Layout, N, A, Dir)
           )),
    forall(( needed(N, A), tabled(N, A), once(rule(N, A, _, _)) ),
           format(S, '-> table(<p:~w>).~n', [N])),
    forall(( needed(N, A), rule(N, A, H, B) ),
           jena_rule(Types, H, B, S)),
    flat_goal(Query, Types, FlatQuery),
    directory_file_path(Dir, 'query.txt', QFile),
    setup_call_cleanup(
        open(QFile, write, Q, [encoding(utf8)]),
        jena_query(FlatQuery, Q),
        close(Q)).

%!  jena_layout(+Name, +Arity, -Layout)
%
%   Arity is the number of columns, i.e., after replacing compound terms.

jena_layout(_, 1, unary) :- !.
jena_layout(_, 2, binary) :- !.
jena_layout(N, A, functor) :-
    rule(N, _, _, _),
    !,
    (   has_fact(N, _)
    ->  format(user_error, 'orb_unsupported: ~w/~w has facts and rules~n',
               [N, A]),
        halt(3)
    ;   true
    ).
jena_layout(N, 3, triple) :-
    forall(( needed(N2, A2), rule(N2, A2, _, B),
             ( body_goal(B, not(G)) ; body_goal(B, G) ),
             functor(G, N, 3)
           ),
           ( arg(2, G, P), atomic(P) )),
    !.
jena_layout(_, _, node).

jena_facts(Layout, N, A, Dir) :-
    format(atom(File), '~w/~w.~w', [Dir, N, Layout]),
    setup_call_cleanup(
        open(File, write, S, [encoding(utf8), buffer(full)]),
        forall(fact(N, A, F),
               ( F =.. [_|Args],
                 forall(nth1(I, Args, X),
                        ( ( I > 1 -> put_char(S, '\t') ; true ),
                          jena_uri(X, U),
                          write(S, U)
                        )),
                 nl(S)
               )),
        close(S)).

jena_uri(X, X) :- integer(X), !.
jena_uri(X, U) :-
    term_to_text(X, A),
    (   simple_uri(A)
    ->  U = A
    ;   uri_encoded(query_value, A, U0),
        atomic_list_concat(L1, '(', U0), atomic_list_concat(L1, '%28', U1),
        atomic_list_concat(L2, ')', U1), atomic_list_concat(L2, '%29', U2),
        atomic_list_concat(L3, '\'', U2), atomic_list_concat(L3, '%27', U3),
        atomic_list_concat(L4, ',', U3), atomic_list_concat(L4, '%2C', U)
    ).

simple_uri(A) :-
    atom_codes(A, Cs),
    Cs \== [],
    forall(member(C, Cs), plain_code(C)).

jena_rule(Types, H, B, S) :-
    \+ \+ ( flat_goal(H, Types, FH),
            flat_body(B, Types, Gs0),
            unify_equal(Gs0, Gs),
            term_variables(FH-Gs, Vars),
            length(Vars, End),
            term_singletons(FH-Gs, Singletons),
            jena_singletons(Singletons, 1),
            numbervars(FH-Gs, 0, _),
            write(S, '['),
            jena_goal(FH, S, End, End1),
            write(S, ' <- '),
            jena_body(Gs, S, End1),
            write(S, ']\n')
          ).

%   Note that all ?_ in a rule are the same variable.

jena_singletons([], _).
jena_singletons(['$VAR'('_', I)|T], I) :-
    I2 is I+1,
    jena_singletons(T, I2).

jena_body([], _, _).
jena_body([H|T], S, N0) :-
    jena_goal(H, S, N0, N),
    (   T == []
    ->  true
    ;   write(S, ', '),
        jena_body(T, S, N)
    ).

jena_goal(not(G), S, N0, N) :-
    !,
    functor(G, P, A),
    jena_layout(P, A, Layout),
    (   memberchk(Layout, [unary, binary]),
        \+ rule(P, _, _, _)
    ->  true
    ;   format(user_error, 'orb_unsupported: noValue only considers facts~n',
               []),
        halt(3)
    ),
    write(S, 'noValue'),
    jena_goal(G, S, N0, N).
jena_goal(G, S, N, N) :-
    G =.. [Op,A,B],
    memberchk(Op-JOp, [(\=)-notEqual, (\==)-notEqual, (==)-equal]),
    !,
    format(S, '~w(', [JOp]), jena_term(A, S), write(S, ', '),
    jena_term(B, S), write(S, ')').
jena_goal(G, S, N0, N) :-
    functor(G, P, A),
    G =.. [_|Args],
    jena_layout(P, A, Layout),
    jena_triple(Layout, P, Args, S, N0, N).

jena_triple(unary, P, [X], S, N, N) :-
    write(S, '('), jena_term(X, S), format(S, ' <p:~w> <true>)', [P]).
jena_triple(binary, P, [X,Y], S, N, N) :-
    write(S, '('), jena_term(X, S), format(S, ' <p:~w> ', [P]),
    jena_term(Y, S), write(S, ')').
jena_triple(triple, _, [X,P,Y], S, N, N) :-
    write(S, '('), jena_term(X, S), write(S, ' '), jena_term(P, S),
    write(S, ' '), jena_term(Y, S), write(S, ')').
jena_triple(functor, P, [X|Args], S, N, N) :-
    write(S, '('), jena_term(X, S), format(S, ' <p:~w> args(', [P]),
    forall(nth1(I, Args, Y),
           ( ( I > 1 -> write(S, ', ') ; true ),
             jena_term(Y, S)
           )),
    write(S, '))').
jena_triple(node, P, Args, S, N0, N) :-
    N is N0+1,
    findall(I-X, ( nth1(I, Args, X), X \= '$VAR'('_', _) ), IXs),
    forall(nth1(C, IXs, I-X),
           ( ( C > 1 -> write(S, ', ') ; true ),
             format(S, '(?V~d <p:~w~d> ', [N0, P, I]),
             jena_term(X, S),
             write(S, ')')
           )).

jena_term('$VAR'('_', I), S) :- !, format(S, '?S~d', [I]).
jena_term('$VAR'(N), S) :- !, format(S, '?V~d', [N]).
jena_term(X, S) :- jena_uri(X, U), format(S, '<~w>', [U]).

%   Query: layout, predicate and arguments, each on a line.

jena_query(Query, S) :-
    functor(Query, N, A),
    jena_layout(N, A, Layout),
    format(S, '~w~n~w~n', [Layout, N]),
    Query =.. [_|Args],
    forall(member(X, Args),
           (   var(X)
           ->  format(S, '_~n', [])
           ;   jena_uri(X, U),
               format(S, '=~w~n', [U])
           )).
