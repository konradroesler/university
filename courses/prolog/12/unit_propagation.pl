:- module(unit_propagation, [ unit_propagation/2 ]).
:- use_module(al_literals, [ negate_lit/2 ]).


update_clause(L, K, _) :-
    member(L, K), !, fail.
update_clause(L, K, K2) :-
    negate_lit(L, LN),
    select(LN, K, K2), !.
update_clause(_, K, K).

unit_propagation_literal(KM, L, KM2) :-
    findall(K2, (member(K, KM), update_clause(L, K, K2)), KM2).

unit_propagation(K, K3) :-
    member([L], K), !,
    unit_propagation_literal(K, L, K2),
    unit_propagation(K2, K3).

unit_propagation(K, K).
