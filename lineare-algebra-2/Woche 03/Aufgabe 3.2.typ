#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 3,
  problem-number: 2,
  doc
)

= Teilaufgabe i)

Sei $lambda != 0$, also existiert $lambda^(-1)$

Das charakteristische Polynom ist
$
p_A (lambda) = det(A - lambda I_n) = det(mat(-lambda, 0, 0,  ..., -a_0;1, -lambda, 0, ..., -a_1; 0, 1, -lambda,  dots.down, -a_2; dots.v, dots.v, dots.down, dots.down, dots.v;0, 0, ..., ..., -a_(n-1)))
$
Diese Matrix kann in obere Dreiecksform gebracht werden. Die erste Zeile wird $lambda^(-1)$ mal auf die zweite addiert.
$
= det(mat(-lambda, 0, 0,  ..., -a_0;1 - lambda lambda^(-1), -lambda, 0, ..., -a_1 - lambda^(-1) a_0; 0, 1, -lambda,  dots.down, -a_2; dots.v, dots.v, dots.down, dots.down, dots.v;0, 0, ..., ..., -a_(n-1))) = det(mat(-lambda, 0, 0,  ..., -a_0; 0, -lambda, 0, ..., -a_1 - lambda^(-1) a_0; 0, 1, -lambda,  dots.down, -a_2; dots.v, dots.v, dots.down, dots.down, dots.v;0, 0, ..., ..., -a_(n-1)))
$
Dies wird für alle weiteren Zeilen fortgeführt.
$
= det(mat(-lambda, 0, 0,  ..., -a_0; 0, -lambda, 0, ..., -a_1 - lambda^(-1) a_0; 0, 0, -lambda,  dots.down, -a_2 - lambda^(-1) a_1 - lambda^(-2) a_0; dots.v, dots.v, dots.down, dots.down, dots.v;0, 0, ..., ...,  -lambda + sum_(i = 0)^(n-1) -lambda^(i-n+1) a_i))
$
Nach den Eigenschaften der Determinante können wir die Diagonaleinträge multiplizieren und erhalten
$
= (-lambda)^(n-1) dot (-lambda + sum_(i = 0)^(n-1) -lambda^(i-n+1) a_i) = (-1)^(n-1) dot lambda^(n-1) dot (-1) (lambda + sum_(i = 0)^(n-1) lambda^(i-n+1) a_i) \
= (-1)^n dot (lambda^(1+n-1)+sum_(i = 0)^(n-1) lambda^(i-n+1+n-1) a_i) = (-1)^n dot (lambda^n + sum_(i = 0)^(n-1) a_i lambda^i) \
= (-1)^n (a_0 + a_1 lambda + ... + a_(n-1) lambda^(n-1) + lambda^n)
$

Für den Speziallfall $lambda = 0$ gilt:
$
p_A (lambda) = det(A) = det(mat(0, 0, 0,  ..., -a_0;1, 0, 0, ..., -a_1; 0, 1, 0,  dots.down, -a_2; dots.v, dots.v, dots.down, dots.down, dots.v;0, 0, ..., ..., -a_(n-1)))
$
Die erste Zeile wird $n-1$-mal mit der darunterliegenden Zeile getauscht. Damit ergibt sich
$
= (-1)^(n-1) det(mat(1, 0, 0, ..., -a_1; 0, 1, 0,  dots.down, -a_2; dots.v, dots.v, dots.down, dots.down, dots.v;0, 0, ..., ..., -a_(n-1); 0, 0, ..., ..., -a_0))
$
und die Determinante ist wieder das Produkt der Diagonaleinträge und somit 
$
= (-1)^(n-1) (-a_0) = (-1)^n a_0
$
#endproof

= Teilaufgabe ii)

== Invertierbarkeit von $V$

Die Matrix $V$ ist genau dann invertierbar, wenn sie vollen Spalten- oder Zeilenrang hat.

Es soll gelten, da $lambda_1,dots,lambda_n$ Nullstellen des Polynoms mit Koeffizienten $b_0,dots b_(n-1)$ sind:
$
mat(1, lambda_1, ..., lambda_1^(n-1);1,lambda_2,...,lambda_2^(n-1);dots.v,dots.v,dots.v,dots.v;1,lambda_n,...,lambda_n^(n-1)) dot vec(b_0,b_1,dots.v,b_(n-1)) = vec(0,0,dots.v,0)
$
Sei $q$ das Polynom mit den Koeffizienten $b_0, ..., b_(n-1)$, dann sind $lambda_1, ..., lambda_n$ die Nullstellen dieses Polynoms. Das Polynom $q$ besitzt maximal $"Grad"(q) = n-1$ Nullstellen. Da $V in RR^(n,n)$ gilt und $lambda_i != lambda_j$ für $i != j$ gilt, hat $q$ laut Matrix $n$ Nullstellen. Das ist ein Widerspruch. Da wir den Nullvektor nur erhalten können, indem wir die Matrix mit dem Nullvektor multiplizieren, folgt $rg(V) = n$ $==>$ $V$ ist invertierbar.

== $V A = D V$

Da $V$ invertierbar ist, gilt
$
A = V^(-1) D V <==> V A = D V
$
$
V A = mat(1, lambda_1, ..., lambda_1^(n-1);1,lambda_2, ..., lambda_2^(n-1);dots.v, dots.v, , dots.v;1, lambda_(n), ..., lambda_n^(n-1)) dot mat(0,0,...,0,-a_0;1,0,...,0,-a_1;0,1,dots.down,0,-a_2;
dots.v, dots.down, dots.down, dots.down, dots.v;0, 0, ..., 1, -a_(n-1)) \
= mat(lambda_1, lambda_1^2, ..., lambda_1^(n-1), -sum_(i = 0)^(n-1)lambda_1^i a_i;lambda_2,lambda_2^2, ..., lambda_2^(n-1), -sum_(i = 0)^(n-1) lambda_2^i a_i;dots.v, dots.v, dots.v, dots.v,dots.v;lambda_n,lambda_n^2, ..., lambda_n^(n-1), -sum_(i = 0)^(n-1) lambda_n^i a_i) = star
$
Es gilt $p(lambda_k) = 0$ für $k in {1, ..., n}$. 
$
p(lambda_k) = sum_(i = 0)^(n-1) lambda_k^i a_i + lambda_k^n = 0 ==> lambda_k^n = - sum_(i=0)^(n-1) lambda_k^i a_i
$
$
star = mat(lambda_1, lambda_1^2, ..., lambda_1^(n-1), lambda_1^n;lambda_2,lambda_2^2, ..., lambda_2^(n-1), lambda_2^n;dots.v, dots.v, dots.v, dots.v,dots.v;lambda_n,lambda_n^2, ..., lambda_n^(n-1), lambda_n^n) = mat(lambda_1, 0, ..., 0;0,lambda_2,...,0;dots.v,dots.v,dots.down,dots.v;0,0,...,lambda_n) dot mat(1,lambda_1,..., lambda_1^(n-1);1,lambda_2, ...,lambda_2^(n-1);dots.v,dots.v,dots.v,dots.v;1,lambda_n,...,lambda_n^(n-1)) = D V
$
$
==> A "ist diagonalisierbar"
$