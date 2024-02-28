#set document(title: "Übung 4, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it
  v(8pt)
}

#align(center, text(size: 22pt, "Übung 4, Aufgabe 1"))
#align(center, text(size: 17pt, "Konrad Rösler"))
#align(center, text(size: 17pt, datetime.today().display("[day]. [month repr:long] [year]")))

= Aufgabe a

Zu zeigen:
#align(center, $sum_(k=1)^n frac(1, sqrt(k)) >= sqrt(n)$)
Beweis:
#align(center, $sum_(k=1)^n frac(1, sqrt(k))$)
Da $n <= k$ gilt, folgt $sqrt(n) <= sqrt(k)$, mit 4.6.k folgt $frac(1, sqrt(n)) >= frac(1, sqrt(k))$.
#align(center, $>= sum_(k=1)^n frac(1, sqrt(n))$)
#align(center, $= frac(1, sqrt(n)) sum_(k=1)^n 1$)
#align(center, $= frac(1, sqrt(n)) n$)
#align(center, $= frac(n, sqrt(n))$)
Unter Verwendung von 8.10 erhalten wir
#align(center, $= frac(n^1, n^(frac(1,2)))$)
#align(center, $= n^1 dot n^(-frac(1,2))$)
Aus 3.14.a folgt
#align(center, $= n^(1-frac(1,2)) = n^frac(1,2) = sqrt(n) #h(10pt) checkmark$)

= Aufgabe b

Zu zeigen:
#align(center, $sum_(k=1)^n frac(1, sqrt(k)) >= sqrt(n) text(" ist bestimmt divergent.")$)

Eine Folge ist bestimmt divergent wenn gilt:
#align(center, $forall K in RR: exists N in NN: forall n >= N: a_N > K$)

Wähle $N > K^2$:
#align(center, $sum_(k=1)^n frac(1, sqrt(k)) >= sqrt(n) >= sqrt(N) > K$)

= Aufgabe c   

Zu zeigen:
#align(center, $root(n, n) <= 1 + frac(2, sqrt(n))$)

Beweis:

#align(center, $root(n, n) <= 1 + frac(2, sqrt(n))$)
#align(center, $==> n <= (1+ frac(2, sqrt(n)))^n$)
#align(center, $==> n <= sum_(k=0)^n binom(n, k) (1)^(n-k) (frac(2, sqrt(n)))^k$)
#align(center, $==> n <= sum_(k=0)^n binom(n, k)(frac(2, sqrt(n)))^k$)

Wir betrachten die ersten Werte: \
$k = 0: binom(n, 0)(frac(2, sqrt(n)))^0 = 1$ \
$k = 1: binom(n, 1)(frac(2, sqrt(n)))^1 = binom(n, 1)(frac(2, sqrt(n))) = 2 sqrt(n)$ \
$k = 2: binom(n, 2) (frac(2, sqrt(n)))^2 = binom(n, 2) (frac(4,n)) = frac(1,2)(n^2-n) dot frac(4,n) = 2n-2$
#align(center, $n <= 1 + 2 sqrt(n) + 2n -2$)
#align(center, $==> n + 2 sqrt(n) - 1 >= 0$)
#align(center, $==> (sqrt(n) + 1)^2 - 2 >= 0$)
Da $n >= 1$, folgt $sqrt(n) >= 1$. Damit ist $(sqrt(n) +1) >= 2$ und somit auch $(sqrt(n) +1)^2 >= 2$, also gilt
#align(center, $==> (sqrt(n) + 1)^2 - 2 >= 0$)
Daraus folgt insgesamt
#align(center, $n <= 1+2 sqrt(n)+ 2n -2 = sum_(k=0)^2 binom(n, k) (frac(2, sqrt(n)))^k$)
#align(center, $<= sum_(k=0)^2 binom(n, k) (frac(2, sqrt(n)))^k + sum_(k=3)^(infinity) binom(n, k) (frac(2, sqrt(n)))^k = sum_(k=0)^(infinity) binom(n, k) (frac(2, sqrt(n)))^k$)
Also
#align(center, $n <= sum_(k=0)^(infinity) binom(n, k) (frac(2, sqrt(n)))^k$)
#align(center, $==> root(n,n) <= 1 + frac(2, sqrt(n))$)



= Aufgabe d   
Zu zeigen:
#align(center, $lim_(n arrow infinity) root(n, n) =  1$)
Beweis: \

Sei $epsilon > 0$, wir wählen $N > 4 epsilon^2$. Die Folge konvergiert. \

Es gilt $root(n,n) <= 1 + frac(2, sqrt(n))$, daraus folgt mit 5.12.a
#align(center, $lim_(n arrow infinity) root(n, n) <= lim_(n arrow infinity) 1 + frac(2, sqrt(n))$)
Aus 5.9 folgt:
#align(center, $lim_(n arrow infinity) 1 + frac(2, sqrt(n))$)
#align(center, $= lim_(n arrow infinity) 1 + lim_(n arrow infinity) frac(2, sqrt(n))$)
Zwischenbeweis:
#align(center, $lim_(n arrow infinity) frac(2, sqrt(n)) = 0$)
Wähle $N > 4 epsilon^2$ für ein $frac(1,epsilon) > 0$. \
Es gilt:
#align(center, $abs(frac(2, sqrt(n)) - 0) < frac(1, epsilon)$)
#align(center, $==> #h(5pt) frac(2, sqrt(n)) < frac(1, epsilon)$)
Aus 4.6.k folgt:
#align(center, $==> frac(sqrt(n), 2) >= epsilon$)
#align(center, $==> frac(sqrt(N), 2) >= epsilon$)
#align(center, $==> N >= (2 epsilon)^2$)
#align(center, $==> N >= 4 epsilon^2$)
Mit diesem Zwischenergebnis ergibgt sich schließlich:
#align(center, $= 1 + 0 = 1$)