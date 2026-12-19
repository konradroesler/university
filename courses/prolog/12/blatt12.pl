matnr(638375).

:- use_module(tseitin, [tseitin/2]).
:- use_module(al_nf, [al2nnf/2, al2menge/2]).
:- use_module(dpll, [dpll/1]).
:- ensure_loaded([al]).

sat(F) :- tseitin(F, G), resolvebiimp(G, H), convertnnf(H, I), dpll(I).

% resolve biimplications into implications
resolvebiimp(G, H) :- biimp(G, [], H).
biimp([H | T], A, R) :- al(H), biimp(T, [H | A], R).
biimp([H | T], A, R) :- bi(H, F1, F2), biimp(T, [F1 => F2, F2 => F1 | A], R).
biimp([], H, H).
bi(F1 <=> F2, F1, F2) :- al(F1), al(F2).

convertnnf(H, I) :- conv(H, [], I).
conv([H | T], A, R) :- al2nnf(H, H1), al2menge(H1, H2), append(H2, A, H3), conv(T, H3, R).
conv([], H, H).

pt(node(T, nil, nil)) --> [T].
pt(node(T, nil, R)) --> [T], pt(R).
pt(node(T, L, nil)) --> [T], pt(L).
pt(node(T, L, R)) --> [T], pt(L), pt(R).

bst(node(T, nil, nil), M, N) --> [T], {integer(T), M = T, T = N}.
bst(node(T, nil, R), M, N) --> [T], bstmax(R, M, N), {integer(T), M = T}.
bst(node(T, L, nil), M, N) --> [T], bstmin(L, M, N), {integer(T), T = N}.
bst(node(T, L, R), M, N) --> [T], bstmin(L, M, N), bstmax(R, M, N).

bstmin(node(T, nil, nil), M, N) --> [T], {integer(T), M = T, T =< N}.
bstmin(node(T, nil, R), M, N) --> [T], bstegal(R , M, N), {integer(T), M =< T, T =< N}.
bstmin(node(T, L, nil), M, N) --> [T], bstmin(L, M, N), {integer(T), M =< T, T =< N}.
bstmin(node(T, L, R), M, N) --> [T], bstmin(L, M, N), bstegal(R, M, N), {integer(T), M =< T, T =< N}.

bstmax(node(T, nil, nil), M, N) --> [T], {integer(T), M =< T, T = N}.
bstmax(node(T, nil, R), M, N) --> [T], bstmax(R, M, N), {integer(T), M =< T, T =< N}.
bstmax(node(T, L, nil), M, N) --> [T], bstegal(L, M, N), {integer(T), M =< T, T = N}.
bstmax(node(T, L, R), M, N) --> [T], bstegal(L, M, N), bstmax(R, M, N), {integer(T), M =< T, T =< N}.

bstegal(node(T, nil, nil), M, N) --> [T], {integer(T), M =< T, T =< N}.
bstegal(node(T, nil, R), M, N) --> [T], bstegal(R, M, N), {integer(T), M =< T, T =< N}.
bstegal(node(T, L, nil), M, N) --> [T], bstegal(L, M, N), {integer(T), M =< T, T =< N}.
bstegal(node(T, L, R), M, N) --> [T], bstegal(L, M, N), bstegal(R, M, N), {integer(T), M =< T, T =< N}.
