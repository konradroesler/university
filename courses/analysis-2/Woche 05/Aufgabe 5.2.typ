#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 5,
  problem-number: 2,
  doc
)

= Teilaufgabe a

Sei $(x_n) = n$. Dann ist $(x_n)$ eine Cauchy-Folge. 
$
forall epsilon > 0 : exists N in NN: forall n, m > N: d_phi (n, m) = abs(phi(n) - phi(m)) < epsilon
$
Für $n = m$ is die Aussage wahr. Sei o.E. $n > m$ und $epsilon > 1/N$
$
phi(n) - phi(m) = n/sqrt(1+n^2) - m/sqrt(1 + m^2) = (n sqrt(1+m^2)-m sqrt(1+n^2))/(sqrt(1+n^2) sqrt(1+m^2)) \
< (n sqrt(1+m^2) - m sqrt(1+n^2))/(n m) <= n/(n m) = 1/m <= 1/N = epsilon
$

Beweis: $n sqrt(1+m^2) - m sqrt(1+n^2) <= n$
$
n sqrt(1+m^2) - m sqrt(1+n^2) <= n \
<==> n sqrt(1+m^2) <= n + m sqrt(1+n^2) \
<==> n^2 (1+m^2) <= n^2 + 2 n m sqrt(1+n^2) + m^2 (1+n^2) \
<==> n^2 + n^2m^2 <= n^2 + 2n m sqrt(1+n^2) + m^2 + m^2 n^2 \
<==> 0 <= 2 n m sqrt(1+n^2) + m^2 checkmark
$
Also ist $(x_n)$ eine Cauchy-Folge, konvergiert jedoch nicht im metrischen Raum, denn es soll für ein beliebiges $a$ gelten
$
forall epsilon > 0, exists N in NN: forall n>N: d_phi (n, a) < epsilon
$
aber
$
lim_(n -> oo) d_phi (n, a) = lim_(n -> oo) abs(phi(n) - phi(a)) = lim_(n->oo) phi(n) - lim_(n-> oo) phi(a) = 1- phi(a) = "const."
$
Also konvergiert $(x_n)$ nicht gegen $a$. 

$==>$ der metrische Raum ist nicht vollständig.

= Teilaufgabe b

Sei $(x_n) = n$. Dann ist $(x_n)$ eine Cauchy-Folge, denn
$
forall epsilon > 0: exists N in NN: forall n,m > N: d(x_n, x_m) = abs(n-m)/(n m) < epsilon
$
Für $n = m$ ist die Aussage wahr. Sei $epsilon > 1/N$ und $n != m$, o.E. $m < n$
$
abs(n-m)/(n m) = (n-m)/(n m) < n/(n m) = 1/m < 1/N = epsilon
$
Aber $(x_n)$ konvergiert nicht, denn für ein beliebiges $a$ soll dann gelten
$
forall epsilon > 0: exists N in NN: forall n > N: d(n, a) < epsilon
$
aber sei $epsilon < 1/a$
$
lim_(n->oo) d(n,a) = lim_(n->oo) abs(n-a)/(n a) = lim_(n->oo) (n-a)/(n a) = 1/a > epsilon
$
$==>$ $(x_n)$ konvergiert nicht gegen $a$.

$==>$ der metrische Raum ist nicht vollständig.
