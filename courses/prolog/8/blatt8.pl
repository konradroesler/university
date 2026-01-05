matnr(636812).

:- ensure_loaded([al]).

nu(X, Y) :- X = Y, !, fail.
nu(_, _).
not_member(X, []).
not_member(X, [H|T]) :- not_member(X, T), nu(X, H).

:- op(300, xfx, <=>).

% Einstieg
tseitin(F, L) :- tseitin_f(F, V, L0), L = [V | L0].

% Literale
tseitin_f(F, F, []) :- atomic(F).


% Negation
tseitin_f(~A, X, L) :-
    tseitin_f(A, VA, LA),
    gensym(x, X),
    L = [ X <=> ~VA | LA ].

% Konjunktion
tseitin_f(A /\ B, X, L) :-
    tseitin_f(A, VA, LA),
    tseitin_f(B, VB, LB),
    gensym(x, X),
    append(LA, LB, L0),
    L = [ X <=> (VA /\ VB) | L0 ].

% Disjunktion
tseitin_f(A \/ B, X, L) :-
    tseitin_f(A, VA, LA),
    tseitin_f(B, VB, LB),
    gensym(x, X),
    append(LA, LB, L0),
    L = [ X <=> (VA \/ VB) | L0 ].

% Implikation
tseitin_f(A => B, X, L) :-
    tseitin_f(A, VA, LA),
    tseitin_f(B, VB, LB),
    gensym(x, X),
    append(LA, LB, L0),
    L = [ X <=> (VA => VB) | L0 ].
