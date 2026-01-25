% :- module(blatt12, [sat/1]).

matnr(636812).

:- use_module(dpll, [dpll/1]).
:- use_module(tseitin, [tseitin/1]).

sat(F) :- tseitin(F, KNF), dpll(KNF).
