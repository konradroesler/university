#set document(title: "Übung 6, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern", size: 12pt)

#show heading: it => {
  set text(size: 18pt)
  it  
  v(5pt)
}

#align(center, text(size: 22pt)[Übung 6, Aufgabe 1])
#align(center, text(size: 18pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

= Aufgabe a 
Sei $a_n := sqrt(n+1) - sqrt(n)$. \
Diese Folge ist eine monoton fallende Nullfolge dessen Glieder immer positiv sind. \

Monotonie:
#align(center, $a_n text("monoton fallend" limits(<==>)^text(8.6.c) forall n in NN: a_n >= a_(n+1))$)
#underline("Beweis"): \
#align(center, $a_n >= a_(n+1)$)
#align(center, $sqrt(n+1)-sqrt(n) >= sqrt(n+2)-sqrt(n+1)$)
#align(center, $2 sqrt(n+1) >= sqrt(n+2) + sqrt(n)$)
#align(center, $4n+4 >= 2n+2 + 2 sqrt(n+2)sqrt(n)$)
#align(center, $2n+2 >= 2sqrt(n+2)sqrt(n)$)
#align(center, $n+1 >= sqrt(n+2)sqrt(n) limits(=)^text(8.8) (n+2)^frac(1,2)(n)^frac(1,2) limits(=)^text(3.14.c) ((n+2)n)^(frac(1,2)) = sqrt(n^2+2n)$)
#align(center, $n+ 1= sqrt((n+1)^2) = sqrt(n^2+2n+1) >= sqrt(n^2+2n)$)
#align(center, $==> a_n >= a_(n+1)$)
#align(center, $checkmark$)
#underline("Zwischenbeweis"): $sqrt(n)$ ist monoton wachsend.
#align(center, $sqrt(n+1) >= sqrt(n)$)
#align(center, $==> (sqrt(n+1))^2 >= (sqrt(n))^2$)
#align(center, $==> n+1 >= n$)
#align(center, $==> 1 >= 0$)
#align(center, $checkmark$)

Alle Glieder sind positiv:
#align(center, $forall n in NN: a_n >= 0$)
#underline("Beweis"):
Wegen der Monotonie von $sqrt(n)$:
#align(center, $sqrt(n+1) >= sqrt(n) ==> sqrt(n+1) - sqrt(n) >= 0$)
#align(center, $checkmark$)
$a_n$ ist eine Nullfolge.
#align(center, $limits(lim)_(n arrow infinity) a_n = 0$)
#underline("Beweis"):
#align(center, $limits(lim)_(n arrow infinity) sqrt(n+1) - sqrt(n)$)
#align(center, $= limits(lim)_(n arrow infinity) frac(sqrt(n+1)sqrt(n) - n, sqrt(n))$)
#align(center, $<= limits(lim)_(n arrow infinity) frac(sqrt(n+1)sqrt(n+1) - n, sqrt(n))$)
#align(center, $= limits(lim)_(n arrow infinity) frac(n+1 - n, sqrt(n))$)
#align(center, $= limits(lim)_(n arrow infinity) frac(1, sqrt(n)) = 0$)
#align(center, $checkmark$)
Da wir gezeigt haben, dass $a_n$ eine monoton fallende Nullfolge mit Gliedern größer als Null ist, können wir mit dem Leibniz-Kriterium (9.5) folgern, dass die Reihe bedingt konvergiert.
Die Reihe konvergiert nicht absolut, denn \
#align(center, $limits(sum)_(n=0)^infinity sqrt(n+1) - sqrt(n) text("divergiert")$)
#underline("Beweis"):

Teleskopsumme:

#align(center, $s_m = -sqrt(1) + sqrt(2) - sqrt(2) + sqrt(3) op(plus.minus) dots +sqrt(m-1) - sqrt(m-1) + sqrt(m) - sqrt(m) + sqrt(m+1)$)
#align(center, $= sqrt(m+1) - 1$)

#align(center, $limits(lim)_(m arrow infinity) sqrt(m+1) - 1 text("divergiert")$)
#align(center, $checkmark$)

= Aufgabe b 
#align(center, $s :=limits(sum)_(n = 1)^(infinity) frac(n^2, (3 + frac(1,n))^n)$)
Diese Folge konvergiert absolut.

#underline("Beweis"): \

Betrachte die Reihe 9.2.a):
#align(center, $limits(sum)_(n = 1)^(infinity) frac(n^2, 2^n)$)
Diese konvergiert absolut.
Es gilt 
#align(center, $frac(n^2, (3 + frac(1,n))^n) <= frac(n^2, 2^n)$)
#align(center, $frac(1, (3+frac(1,n))^n) <= frac(1,2^n)$)
#align(center, $(3+frac(1,n))^n > 2^n$)
#align(center, $root(n, (3+frac(1,n))^n) > root(n, 2^n)$)
#align(center, $3 + frac(1,n) > 3 > 2$)
#align(center, $checkmark$)
Die Folge 9.2.a ist also Majorant von $s$ und absolut konvergent. Nach dem Majorantenkriterium 9.9 folgt, dass auch $s$ absolut konvergiert.

= Aufgabe c  
#align(center, $s := limits(sum)_(n=1)^(infinity) frac(2^(n+1), 5 dot 3^n)$)
Quotientenkriterium
#align(center, $frac(abs(a_(n+1)), abs(a_n)) < theta$)
#underline("Beweis"):
#align(center, $frac(abs(a_(n+1)), abs(a_n)) = frac(a_(n+1), a_n) = frac(2^(n+2) dot 5 dot 3^(n),5 dot 3^(n+1) dot 2^(n+1))$)
#align(center, $= frac(2,3) <= theta < 1$)
#align(center, $checkmark$)
Nach dem Quotientenkriterium 9.11 ist $s$ absolut konvergent.

= Aufgabe d
#align(center, $s := limits(sum)_(n=1)^(infinity) frac(2^n dot n!, n^n)$)
Diese Reihe konvergiert absolut.

#align(center, $#emph("Hinweis: im Beweis wird stets der Grenzwert des Quotienten betrachtet")$)

#underline("Beweis"):

#align(center, $frac(abs(a_(n+1)), abs(a_n)) = frac(a_(n+1), a_n) = frac(2^(n+1) (n+1)!, (n+1)^(n+1)) dot frac(n^n, 2^n n!) = frac(2n^n, (n+1)^n) <= theta < 1$)

#align(center, $frac(2n^n, (n+1)^n) < 1$)
#align(center, $==> 2n^n < (n+1)^n$)
#align(center, $==> 2n^n < limits(sum)_(k=0)^n binom(n,k) n^k$)
#align(center, $2n^n < n^n + binom(n, n-1) n^(n-1) + limits(sum)_(k=0)^(n-2) binom(n, k) n^k$)
#align(center, $2n^n < 2n^n + limits(sum)_(k=0)^(n-2) binom(n, k) n^k$)
#align(center, $0 < limits(sum)_(k=0)^(n-2) binom(n, k) n^k$)
#align(center, $checkmark$)

Damit gilt $frac(abs(a_(n+1)), abs(a_n)) <= theta < 1$ und $s$ konvergiert absolut.

= Aufgabe e    
#align(center, $s := limits(sum)_(n=0)^(infinity) frac(n+5, n^2 - 4n + 1)$)
Diese Reihe divergiert.

#underline("Beweis"):
#align(center, $limits(sum)_(n=0)^(infinity) frac(n+5, n^2 - 4n + 1) =  limits(sum)_(n=1)^(infinity) frac(n+4, n^2 - 6n + 6)$)
#align(center, $limits(sum)_(n=1)^(infinity) frac(n+4, n^2 - 6n + 6) = limits(sum)_(n=1)^(infinity) frac(n, n^2 - 6n + 6) + limits(sum)_(n=1)^(infinity) frac(4, n^2 - 6n + 6)$)
Berachte $limits(sum)_(n=1)^(infinity) frac(n, n^2 - 6n + 6)$
#align(center, $frac(1, n) = frac(n, n^2) <= frac(n, n^2 - 6n + 6)$)
#align(center, $n^2 >= n^2 - 6n +6$)
#align(center, $0 >= -6n + 6$)
#align(center, $0 >= -n + 1$)
#align(center, $n >= 1$)
#align(center, $checkmark$)
Damit gilt 
#align(center, $limits(sum)_(n=1)^(infinity) frac(1, n) <= limits(sum)_(n=1)^(infinity) frac(n, n^2 - 6n + 6)$)
Da $limits(sum)_(n=1)^(infinity) frac(1, n)$ divergiert, muss nach dem Minorantenkriterium auch $s$ divergieren.