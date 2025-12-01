nimm3(X, [X|T], T).
nimm3(X, [Y|T1], [Y|T2]) :- nimm3(X, T1, T2).
