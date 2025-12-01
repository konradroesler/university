nimm(X, [X|T], T).
nimm(X, [Y|T1], [Y|T2]) :- nimm(X, T1, T2).

resolvente([pos(X)|L1], [neg(X)|L2], R) :- union(L1, L2, R).
resolvente([Y|L1], [Z|L2], R) :- union(
