#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 6,
  problem-number: 3,
  doc
)
#set par(justify: false)

= Teilaufgabe a
$
cal(l)_2 = {(a_v)_(v in NN) | a_v in KK, sum_(v = 0)^oo abs(a_v)^2 < oo} \
norm(a)_2 = (sum_(v = 0)^oo abs(a_v)^2)^(1/2), quad M = { a in cal(l) | norm(a)_2 <= 1}
$

#subhead[abgeschlossen]

Sei $(x_n)$ eine Folge in $M$, d.h. $forall n in NN: x_n in cal(l)_2$. Betrachte $x_n in cal(l)_2$, es gilt 
$
norm(x_n)_2 <= 1 <==> sqrt(sum_(v = 0)^oo abs(x_n_v)^2) <= 1 <==> sum_(v= 0)^oo abs(x_n_v)^2 <= 1
$
Sei $b in cal(l)_2$ und $lim_(n->oo) x_n = b$. Dann gilt 
$
lim_(n->oo) x_n = b <==> forall j in NN: lim_(n -> oo) x_n_j = b_j
$
Da die Summanden konvergieren kann der Grenzwert in die Summe gezogen werden.
$
lim_(n -> oo) norm(x_n)_2 = lim_(n -> oo) sqrt(sum_(v = 0)^oo abs(x_n_v)^2) = sqrt(sum_(v = 0)^oo abs(lim_(n->oo) x_n_v)^2) = sqrt(sum_(v = 0)^oo abs(b_v)^2) = norm(b_n)_2 <= 1 \
==> b_n in cal(l)_2
$
Nach 25.3 ist $M$ abgeschlossen.

#subhead[beschränkt]

$
"diam"(M) = sup{norm(p - q)_2 | p, q in M}
$

Sei $p, q in M$. Dann ist
$
norm(p - q)_2 <= norm(p) + norm(-q) = sum_(v = 0)^oo abs(p_v)^2 + sum_(v= 0)^oo abs(-q_v)^2 = sum_(v = 0)^oo abs(p_v)^2 + sum_(v= 0)^oo abs(q_v)^2 \
<= 1 + 1 = 2
$
Eine obere Schranke für $norm(p -q)_2$ ist $2$, also existiert ein endliches Supremum. Also ist $M$ beschränkt.

= Teilaufgabe b

Sei eine Überdeckung 
$
U := {B_(1/2)(u) | u in M: exists N in NN: forall n > N: u_n = 0} 
$
zu zeigen: Alle $x in M$ sind in einem $B_1 (u)$. Wähle $N$ so, dass $exists M < N$ mit $x_M != 0$. Dann ist $u_n = x_n$ für $n <= N$  und $u_n = 0$ für $n > N$. Dann gilt
$
norm(u - x)_2 = sqrt(sum_(v =0)^oo abs(u_v - x_v)^2) =sqrt( sum_(v = 0)^N underbrace(abs(u_v - x_v)^2, 0) + sum_(v = N+1)^oo abs(u_v - x_v)^2) \
$
Es gilt $exists n in NN$, mit $x_n != 0$ und $sqrt(sum_(v = 0)^oo abs(x_v)^2) <= 1 ==> sqrt(sum_(v= 0)^oo abs(x_v)^2) < 1$ wenn $v != n$.
$
= sqrt(sum_(v = N+1)^oo abs(x_v)^2) < 1
$
Also ist jede Folge in $M$ auch in einer der $B_(1) (u)$. Jetzt ist zu zeigen, dass es keine endliche Überdeckung gibt. Sei $U$ endlich, dann gibt es ein Maximales $u$, so dass $N$ maximal ist. Sei $u'$ diese Folge mit maximalem $N$. Dann sei $e_(N+1) in cal(l)_2$ die Folge mit $e_n = delta_(N+1 n)$. Dann gilt für alle $u$
$
norm(u - e_(N+1)) = sqrt(sum_(v = 0)^oo abs(u_v - delta_(N+1 n))^2) = sqrt(sum_(v = 0)^oo abs(u_v)^2 + sum_(v = N+1)^oo abs(delta_(N+1 n))^2)
$
Es gilt
$
sum_(v = 0)^oo abs(u_v)^2 > 0 "und" sum_(v = N+1)^oo abs(delta_(N+1 n))^2 = 1
$
$
==> norm(u-e_(N+1)) > 1
$
Dies funktioniert analog mit allen $u$. Also ist $e_(N+1)$ in keinem $B_(1) (u)$ und somit nicht in der endlichen Überdeckung. 

Es folgt, dass $M$  nicht kompakt ist.