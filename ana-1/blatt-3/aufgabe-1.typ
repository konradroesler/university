#set document(title: "Blatt 3 Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")

#align(center, text("Aufgabe 1", size: 24pt, weight: 550))
#align(center, text("Konrad Rösler", size: 14pt))
#align(center, text(datetime.today().display("[day]. [month repr:long] [year]"), size: 14pt))

= Aufgabe a

#align(center, $(s_m)_(m in NN) = sum_(n = 1)^(infinity) frac(1, n(n+1)(n+2))$)
Partialbruchzerlegung: \
#align(center, $frac(A, n) + frac(B, n+1) + frac(C, n+2)$)
#align(center, $= frac(A(n+1)(n+2) + B n (n+2) + C n (n+1), n(n+1)(n+2))$)
#align(center, $= frac(A(n^2+3n+2) + B(n^2+2n) + C(n^2+n), n(n+1)(n+2))$)
#align(center, $= frac(A n^2 + 3 A n + 2 A + B n^2 + 2 B n + C n^2 + C n, n(n+1)(n+2))$)
#v(10pt)
I. $2 A = 1$, #h(138pt)$A = frac(1,2)$ \
II. $3 A n + B n + C n = 0$, #h(20pt) $3 A + B + C = 0$ \
III. $A n^2 + B n^2 + C n^2 = 0$, #h(11pt)$A + B + C = 0$ \
 
II'. $frac(3,2) + 2 B + C = 0$ \
III'. $frac(1,2) + B + C = 0$, #h(59pt) $C = -B - frac(1,2)$ \

II''. $frac(3,2) + 2B - B - frac(1,2) = 0$, #h(35pt) $B = -1$ 

III''. $frac(1,2) -1 +C = 0$, #h(59pt) $C = frac(1,2)$

einsetzen in den Ursprungsterm:
#align(center, $(s_m)_(m in NN) = sum_(n = 1)^m frac(1, 2n) - frac(1, n+1) + frac(1, 2(n+2))$)
#align(center, $= frac(1,2) sum_(n = 1)^m frac(1, n) - frac(2, n+1) + frac(1, n+2)$)

Wir betrachten die Teleskopsumme des Terms.

Wir definieren $x_n := frac(1,n)$

#align(center, text($s_m = sum_(n = 1)^m x_n - 2x_(n+1) + x_(n+1)$))
Ausgeschrieben erhalten wir für $s_m$:

$a_1 + a_2 + dots + a_m$, mit $a_n = x_n - 2x_(n+1) + x_(n+2)$, also

$2 s_m = x_1 - 2x_2 + x_3 + x_2 - 2x_3 + x_4 + dots+ x_(m-1) - 2x_m + x_(m+1) + x_m - 2x_(m+1) + x_(m+2)$ \
#h(22pt) $= x_1 - x_2 - x_(m+1) + x_(m + 2)$ \
#h(6pt)$s_m = frac(1,2)(x_1 - x_2 - x_(m+1) + x_(m+2))$

eingesetzt ergibt dies:

#align(center, $s_m = frac(1,2)(frac(1,1) - frac(1,2) - frac(1, m+1) + frac(1, m+2))$)

Grenzwertbetrachtung:

#align(center, $lim_(m arrow infinity) s_m $)
#align(center, $= lim_(m arrow infinity) frac(1,2)(frac(1,1) - frac(1,2) - frac(1, m+1) + frac(1, m+2))$) 
#align(center,$= lim_(m arrow infinity) frac(1,4) - frac(1, 2m+2) +frac(1, 2m+4)$)
#align(center, $= lim_(m arrow infinity) frac(1,4) - lim_(m arrow infinity) frac(1, 2m+2) + lim_(m arrow infinity) frac(1, 2m+4)$)
#align(center, $= frac(1,4) - 0 - 0 = frac(1,4)$)

Die Reihe konvergiert also gegen $frac(1,4)$.

= Aufgabe b 

#align(center, $(s_m)_(m in NN) = sum_(n = 0)^(infinity) sum_(k = 0)^n binom(n, k) frac(1, 3^(n+k))$)
#align(center, $= sum_(n = 0)^(infinity) sum_(k = 0)^n binom(n, k) (frac(1, 3))^(n+k)$)
#align(center, $= sum_(n = 0)^(infinity) sum_(k = 0)^n binom(n, k) (frac(1, 3))^n (frac(1, 3))^k$)
#align(center, $= sum_(n = 0)^(infinity) (frac(1, 3))^n sum_(k = 0)^n binom(n, k) (frac(1, 3))^k$)
Unter der Verwendung des Binomialsatzes ergibt sich
#align(center, $= sum_(n = 0)^(infinity) (frac(1, 3))^n (1 + frac(1,3))^n$)
#align(center, $= sum_(n = 0)^(infinity) (frac(1, 3))^n (frac(4, 3))^n$)
#align(center, $= sum_(n = 0)^(infinity) (frac(4, 9))^n$)
Dies ist eine geometrische Reihe.

Grenzwertbetrachtung:
#align(center, $lim_(m arrow infinity) s_m$)
#align(center, $= lim_(m arrow infinity) sum_(n= 0)^m (frac(4,9))^n$) 
#align(center, $= lim_(m arrow infinity) frac(1 - (frac(4, 9))^(m+1), 1 - frac(4,9))$)
#align(center, $= frac(1 - 0, 1 - frac(4,9))$)
#align(center, $= frac(1, 1 - frac(4,9)) = frac(9, 5)$)
Die Reihe konvergiert also gegen $frac(9,5)$.

#align(center, $$)

= Aufgabe c   
#align(center, $(s_m)_(m in NN) = sum_(n=0)^m frac(1, (3n+1)(3n+4))$)
Partialbruchzerlegung:
#align(center, $frac(A, 3n+1) + frac(B, 3n+4)$)
#align(center, $= frac(A dot 3n+4 + B dot 3n+1, (3n+1)(3n+4))$)
#align(center, $frac(3 A n + 4 A + 3 B n + B, (3n+1 )(3 n +4))$)
I. $4 A + B = 1$ \
II. $3 A n + 3 B n = 0$, #h(20pt) $A = -B$

I'. $-4 B + B = 1$, #h(32pt) $B = -frac(1, 3)$, #h(20pt) $A = frac(1,3)$ \

einsetzen in den Ursprungsterm:

#align(center, $(s_m)_(m in NN) = sum_(n = 0)^m frac(1, 9n+3) - frac(1, 9n + 12)$)

Wir betrachten den Teleskopsumme: \ 
Wir definieren $x_n = frac(1, 3n+1)$
#align(center, $sum_(n=1)^m x_n - x_(n+1)$)
Ausgeschrieben erhalten wir für $s_m$: \
$a_1 + a_2 + dots + a_m$, mit $a_n = x_n - x_(n+1)$, also \
$s_m = x_0 - x_1 + x_1 - x_2 + dots + x_(m-1) - x_m + x_m - x_(m+1)$ \
$#h(17pt)= x_0 - x_(m+1)$ \
eingesetzt ergibt dies: \
#align(center, $s_m = frac(1, 3(0) + 3) + frac(1, 3m+4) = frac(1,3) + frac(1, 3m+4)$)

Grenzwertbetrachtung:

#align(center, $lim_(m arrow infinity) s_m$)
#align(center, $= lim_(m arrow infinity) (frac(1,3) + frac(1,3m+4))$)
#align(center, $= lim_(m arrow infinity) frac(1,3) + lim_(m arrow infinity) frac(1, 3m+4)$)
#align(center, $= frac(1,3) + 0 = frac(1,3)$)

Die Reihe konvergiert also gegen $frac(1,3)$.

= Aufgabe d 

#align(center, $(s_m)_(m in NN) = sum_(n = 0)^(infinity) frac(1, (2n+1)(2n+3)(2n+5)(2n+7))$)

Partialbruchzerlegung:
#align(center, $frac(A, 2n+1) + frac(B, 2n+3) + frac(C, 2n + 5) + frac(D, 2n + 7)$)
#align(center, $= frac(A(2n+3)(2n+5)(2n+7) + B(2n+1)(2n+5)(2n+7) + C(2n+1)(2n+3)(2n+7) D(2n+1)(2n+3)(2n+5), (2n+1)(2n+3)(2n+5)(2n+7))$)
#align(center, $= frac(A(2n+3)(4 n^2 + 24n + 35) + B(2n+1)(4 n^2 + 24n + 35) + C(4 n^2 + 8n + 3)(2n+7) + D(4 n^2 + 8n + 3)(2n+5), (2n+1)(2n+3)(2n+5)(2n+7))$)
#align(center, $= frac(A(8 n^3 + 48 n^2 + 70n + 12 n^2 + 72n + 105) + B(8 n^3 + 48 n^2 + 70n + 4 n^2 + 24n + 35), (2n+1)(2n+3)(2n+5)(2n+7))$)
#align(center, $#h(20pt) + #h(5pt) frac(C(8 n^3 + 16 n^2+ 6n + 28 n^2+ 56n + 21) + D(8 n^3 + 16 n^2 + 6n + 20 n^2 + 40n + 15), (2n+1)(2n+3)(2n+5)(2n+7))$)
#align(center, $= frac(A(8 n^3 + 60 n^2 + 142n + 105) + B(8 n^3 + 52 n^2 + 94n + 35) + C(8 n^3 + 44 n^2 + 62n + 21) + D(8n^3 + 36 n^2 + 46n + 15), (2n+1)(2n+3)(2n+5)(2n+7))$)

Wir stellen ein Gleichungssystem mithilfe von einem Koeffizientenvergleich auf.

I. $A + B + C + D = 0$, #h(80pt) $D = -C -B -A$\
II. $60A + 52B + 44C + 36D = 0$ \
III. $142A + 94B + 62C + 46D = 0$ \
IV. $105A + 35B + 21C + 15D = 1$ \

II'. $24A + 16B + 8C = 0$, #h(70pt) $C = -3A - 2B$ \
III'. $96A + 48B + 16C = 0$ \
IV'. $90A + 20B + 6C = 0$ 

III''. $48A + 16B = 0$, #h(90pt) $B = -3A$ \
IV''. $72A + 8B = 1$

IV'''. $72A - 24A = 1$, #h(90pt) $A = frac(1, 48), #h(10pt) B = -frac(1,16), #h(10pt) C = frac(1,16), #h(10pt) D = -frac(1,48)$
 
einsetzen in den Ursprungsterm:
#align(center, $s_m = sum_(n = 0)^m (frac(frac(1, 48),(2n+1))-frac(frac(1,16),(2n+3))+frac(frac(1,16),(2n+5))-frac(frac(1,48),(2n+7)))$)
#align(center, $= sum_(n = 0)^m (frac(1, 48(2n+1))-frac(1,16(2n+3))+frac(1,16(2n+5))-frac(1,48(2n+7)))$)
Wir betrachten die Teleskopsumme: \
Wir definieren:
#align(center, $x_n = frac(1,2n+1)$)
Ausgeschrieben erhalten wir für $s_m$: \
$a_0 + a_1 + dots + a_m$, mit $a_n = frac(1,48)x_n - frac(1,16) x_(n+1) + frac(1,16) x_(n+2) - frac(1, 48) x_(n+3)$, also
$s_m = frac(1,48)x_0 - frac(1,16) x_(1) + frac(1,16) x_(2) - frac(1, 48) x_(3) + frac(1,48)x_1 - frac(1,16) x_(2) + frac(1,16) x_(3) - frac(1, 48) x_(4) + frac(1,48)x_2 - frac(1,16) x_(3) + frac(1,16) x_(4) - frac(1, 48) x_(5)$ \
#h(29pt) $+ frac(1,48)x_(m-1) - frac(1,16) x_(m) + frac(1,16) x_(m+1) - frac(1, 48) x_(m+2) + frac(1,48)x_m - frac(1,16) x_(m+1) + frac(1,16) x_(m+2) - frac(1, 48) x_(m+3)$ \

Nach dem Kürzen ergibt sich:
#align(center, $s_m = frac(1, 48) x_0 - frac(1,16) x_1 + frac(1,48) x_1-frac(1,48) x_(m+2) + frac(1,16) x_(m+2) - frac(1,48) x_(m+3)$) 
Eingesetzt gibt das:
#align(center, $s_m = frac(1,48) frac(1, 2(0) +1) - frac(1,16) frac(1, 2(1)+1) + frac(1,48) frac(1, 2(1)+1) - frac(1,48) frac(1, 2m+5) +frac(1,16) frac(1, 2m+5) - frac(1, 48) frac(1, 2m+7)$)\
#align(center, $= frac(1,90) - frac(1,48) frac(1, 2m+5) +frac(1,16) frac(1, 2m+5) - frac(1, 48) frac(1, 2m+7)$)
Grenzwertbetrachtung:
#align(center, $lim_(m arrow infinity) s_m$)
#align(center, $= lim_(m arrow infinity) (frac(1,90) - frac(1,48) frac(1, 2m+5) +frac(1,16) frac(1, 2m+5) - frac(1, 48) frac(1, 2m+7))$)
#align(center, $= lim_(m arrow infinity) frac(1,90) - lim_(m arrow infinity) frac(1,48) frac(1,2m+5) + lim_(m arrow infinity) frac(1,16) frac(1, 2m+5) - lim_(m arrow infinity) frac(1,48) frac(1, 2m+7)$)
#align(center, $= frac(1, 90) - 0 + 0 - 0 = frac(1,90)$)

Die Reihe konvergiert also gegen den Wert $frac(1,90)$.
