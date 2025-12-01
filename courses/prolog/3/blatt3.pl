matrn(636812).

tanz(kreis).
tanz(hoch(X)) :- tanz(X).
tanz(runter(X)) :- tanz(X).
tanz(salto(X)) :- tanz(X).

gefahr(kreis).
gefahr(hoch(X)) :- gefahr(X).
gefahr(salto(hoch(X))) :- gefahr(X).
gefahr(runter(hoch(X))) :- gefahr(X).
gefahr(runter(salto(hoch(X))) :- gefahr(X).

duett(kreis, kreis).
duett(runter(X), hoch(Y)) :- duett(X, Y).
duett(hoch(X), runter(Y)) :- duett(X, Y).
duett(salto(X), salto(Y)) :- duett(X, Y).
