:- module(pure_literal,
          [ knf_shell/0
          , pure_literal/2
          ]).

matrn(636912).

:- use_module(al_nf, [al2knf/2]).
:- use_module(al_literals, [negate_lit/2]).

knf_shell :-
    write('> '),
    read(Input),
    ( Input == bye
    -> true
    ;  al2knf(Input, KNF),
       write(KNF), nl,
       knf_shell
    ).

is_literal(L, KM) :-
    member(K, KM),
    member(L, K).

is_pure_literal(L, KM) :-
    is_literal(L, KM),
    negate_lit(L, NL),
    \+ is_literal(NL, KM).

remove_clauses_with_literal(_, [], []).
remove_clauses_with_literal(L, [K|Ks], R) :-
    ( member(L, K)
    -> remove_clauses_with_literal(L, Ks, R)
    ;  R = [K|R2],
       remove_clauses_with_literal(L, Ks, R2)
    ).

pure_literal(KM, KM2) :-
    ( is_pure_literal(L, KM)
    -> remove_clauses_with_literal(L, KM, KM1),
       pure_literal(KM1, KM2)
    ;  KM2 = KM
    ).
