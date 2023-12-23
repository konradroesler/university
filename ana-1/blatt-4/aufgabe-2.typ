#set document(title: "Übung 4, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it
  v(8pt)
}

#align(center, text(size: 22pt, "Übung 4, Aufgabe 2"))
#align(center, text(size: 17pt, "Konrad Rösler"))
#align(center, text(size: 17pt, datetime.today().display("[day]. [month repr:long] [year]")))

= Aufgabe a 

Sei $(a_n)$ eine Folge und $0 < q < 1$, für $(a_n)$ soll gelten $abs(a_(n+1) - a_n) <= q abs(a_n - a_(n-1))$ für alle $n > n_0$. \
Es ist zu zeigen, dass eine solche Folge eine Cauchy-Folge ist. Logisch äquivalent ist es zu zeigen, dass die Folge $(a_n)$ konvergiert. \

Betrachte: 
#align(center, $abs(a_n - a_m)$)
Zwischenbetrachtung:
#align(center, $abs(a_n - a_m)$)
#align(center, $= abs(a_n - a_(n-1) + a_(n-1) - dots + a_(m-1) - a_m)$)
#align(center, $<= abs(a_n - a_(n-1)) + abs(a_(n-1) - a_(n-2)) + dots + abs(a_(m-1) - a_m)$)
Für ein $abs(a_n - a_(n-1))$ gilt:
#align(center, $abs(a_n-n_(n-1)) <= q abs(a_(n-1)-n_(n-2)) <= ... <= q^(n - n_0) abs(a_(n_0) - a_(n_0 - 1))$)
Ein Term $abs(a_n - a_m)$ lässt sich so folgerndermaßen ausdrücken.
#align(center, $<= sum_(k = m)^(n-1) q^(k-n_0) abs(a_(n_0) - a_(n_0 - 1))$)
#align(center, $= sum_(k = m)^(n-1) q^(k) (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1))$)
#align(center, $= sum_(k = m)^(n-1) q^(k) (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1))$)
#align(center, $= (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1)) sum_(k = m)^(n-1) q^(k)$)
Indexverschiebung um $m$.
#align(center, $= (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1)) sum_(k = 0)^(n-m-1) q^(k+m)$)
#align(center, $= q^m (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1)) sum_(k = 0)^(n-m-1) q^(k)$)
Es ist eine geometrische Reihe zu erkennen.
#align(center, $= q^m (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1)) frac(1-q^(n-m), 1 - q)$)
Für hohe $n, m$ konvergiert die geometrische Reihe
#align(center, $= q^m (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1)) frac(1, 1 - q)$)
Da $0 < q < 1$  und $m > n_0$ gilt, folgt $q^m dot (frac(1, q))^(n_0) <= 1$ und somit konvergiert der Term für große $m$ gegen 0.
#align(center, $lim_(m arrow infinity) q^m (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1)) frac(1, 1 - q)$)
#align(center, $= lim_(m arrow infinity) q^m (frac(1, q))^(n_0) dot lim_(m arrow infinity) abs(a_(n_0) - a_(n_0 - 1)) frac(1, 1 - q)$)
#align(center, $= 0 dot lim_(m arrow infinity) abs(a_(n_0) - a_(n_0 - 1)) frac(1, 1 - q)$)
#align(center, $= 0$)
Wähle also $epsilon > 0$ und $epsilon > q^m (frac(1, q))^(n_0) abs(a_(n_0) - a_(n_0 - 1)) frac(1, 1 - q)$, dann existiert ein $m$ für das 
#align(center, $abs(a_n - a_m) < epsilon$) gilt.

= Aufgabe b   
Wir ziegen mit einem Gegenbeispiel, dass aus $abs(a_(n+1) - a_n) < abs(a_n - a_(n-1))$ nicht notwendigerweise folgt, dass $(a_n)$ eine Cauchy-Folge ist.

Betrachte die harmonische Reihe.
#align(center, $(a_n) = sum_(k = 1)^(n) frac(1, n)$)
Wie in der Übung bereits gezeigt ist diese bestimmt divergent.
Weiterhin gilt die obige Bedingung für alle $a_n$.
#align(center, $abs(a_(n+1) - a_n) = abs(frac(1, n+1)) = frac(1, n+1)$)
#align(center, $abs(a_(n) - a_(n-1)) = abs(frac(1, n)) = frac(1,n)$)
#align(center, $frac(1, n+1) < frac(1,n)$)
#align(center, $n+1 > n$)
#align(center, $1 > 0$)
Aus der obigen Ungleichung folgt also nicht immer, dass $(a_n)$ eine Cauchy-Folge ist.


