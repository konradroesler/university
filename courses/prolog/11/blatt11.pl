:- module(dpll, [dpll/1]).

:- matrn(636812).

:- use_module(pure_literal, [pure_literal/2]).
:- use_module(unit_propagation, [unit_propagation/2]).

dpll([]).

dpll(KM) :-
