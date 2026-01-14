:- module(pure_literal, [ pure_literal/2 ]).
:- use_module(al_literals, [ negate_lit/2 ]).
:- use_module(al_nf, [ literal/2 ]).


remove_literal(L, KM, KM2) :-
    findall(K, (member(K, KM), \+ member(L, K)), KM2).

is_pure_literal(L, KM) :-
    literal(L, KM),  negate_lit(L, LN), \+ literal(LN, KM).

pure_literal(KM, KM3) :-
    is_pure_literal(L, KM), !,
    remove_literal(L, KM, KM2),
    pure_literal(KM2, KM3).

pure_literal(KM, KM).
