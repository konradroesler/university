#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [3],
  problem-number: [3],
  doc
)

= Teilaufgabe a)

#bold[Existenz:]
$
mu_F ([a, b[) = F(b) - F(a)
$
Wir zeigen zuerst, dass $mu_F$ ein Inhalt ist

#bold[1)] $mu_F (emptyset) = 0$

#bold[2)] Seien $A, B in frak(Q)$ disjunkte endliche Intervallsummen.

Für $[a, b[$ und $[b, c[$ gilt 
$
mu_F ([a, b[ union [b, c[) &= mu_F ([a, c[) \
&= F(c) - F(a) \
&= F(c) - F(b) + F(b) - F(c) \
&= mu_F ([c, b[) + mu_F ([b, c\[)
$

Für $[a, b[$ und $[c, d[$ mit $c > b$ gilt 
$
mu_F ([a, b[ union [c, d[) = F(b) - F(a) + F(d) - F(c)
$
denn mit $[b, c[$ gilt 
$
mu_F ([a, d[) &= mu_F (([a, b[ union [c, d[) union [b, c[) \
&= mu_F ([a, b[ union [c, d[) + F(c) - F(b) \
&= F(b) - F(a) + F(d) - F(c) + F(c) - F(b) \
&= F(d) - F(a)
$
Da die Vereinigung zweier endlicher disjunkter Intervallsummen aus Vereinigungen dieser Art zusammengesetzt ist, ist mit der iterativen Anwendung von
$
mu_F ([a, b[ union [c, d[) = mu_F ([a, b[) + [c, d[)
$
gezeigt, dass
$
mu_F (A union B) = mu_F (A) + mu_F (B)
$

Damit ist $mu_F$ ein Inhalt auf $frak(Q)(RR)$.

#bold[Eindeutigkeit:]

Da $mu_F$ ein Maß ist, gilt für jede beliebige endliche 1-dimensionale Quadersumme $A = union.big_(k = 1)^m [a_m, b_m[$ und $a_m, b_m in RR, a_m < b_m$ für alle $m$. Wir können wie in der Vorlesung besprochen annehmen, dass die Vereinigung disjunkt ist. Weiterhin ist $mu_F$ ein Inhalt und die Quadersumme endlich, es gilt also
$
mu_F (A) = mu_F (union.big_(k=1)^m \[a_m, b_m \[ ) = sum_(k = 1)^m mu_F (\[a_m, b_m \[ )
$
$mu_F$ ist also über die gegebene Eigenschaft für ganz $frak(Q)(RR)$ definiert und somit eindeutig.

= Teilaufgabe b)

"$<==$": $F - G = c$ ist konstant. Dann gilt für $[a, b[ in frak(Q)(RR)$ 
$
mu_F ([a, b[) &= F(b) - F(a) \
&= (G + c)(b) - (F + c)(a) \
&= G(b) + c(b) - F(a) - c(a) \
&= G(b) + c - G(a) - c \
&= G(b) - G(a) \
&= mu_G ([a, b[)
$

"$==>$": Es gilt $mu_F = mu_G$. Angenommen, $F - G$ ist nicht konstant, dann existiert $[a, b[ in frak(Q)(RR)$, so dass $(F - G)(a) != (F - G)(b)$. Sei $(F - G)(a) = c$ und $(F - G)(b) = d$. Dann gilt 
$
mu_F ([a, b[) = F(b) - F(a) = G(b) + d - G(a) - c = mu_G ([a, b[) + d - c
$
Da per Vorraussetzung aber $d != c$ gilt, folgt $mu_F != mu_G$. Dies ist ein Widerspruch zu unserer Annahme. Also muss $F - G$ ist konstant gelten.

Damit sind beide Richtungen der Äquivalenz bewiesen. 

= Teilaufgabe c)

== $F$ ist nicht fallend

Sei $x, y in RR$ und $x <= y$.

#bold[Fall 1:] $x, y >= 0$. Dann gilt 
$
F(x) <= F(y) &<==> mu ([0, x[) <= mu ([0, y[) \
&<==> mu ([0, x[) <= mu ([0, x[ union [x, y[) \
&<==> mu ([0, x[) <= mu ([0, x[) + mu ([x, y[) \
&<==> 0 <= mu ([x, y[)
$

#bold[Fall 2:] $x < 0, y >= 0$
$
F(x) <= F(y) &<==> - mu ([x, 0[) <= mu ([0, y[) \
&<==> 0 <= mu ([x, 0[) + mu ([0, y[)
$
Inhalte sind positiv definit.

#bold[Fall 3:] $x, y < 0$
$
F(x) <= F(y) &<==> - mu ([x, 0[) <= - mu ([y, 0[) \
&<==>  mu ([y, 0[) <= mu ([x, 0[) \
&<==>  mu ([y, 0[) <= mu ([x, y[ union [y, 0[) \
&<==>  mu ([y, 0[) <= mu ([x, y[) +mu ([y, 0[) \
&<==>  0 <= mu ([x, y[) \
$
Inhalte sind positiv definit.

== $mu = mu_F$ 

$
mu_F ([a, b[) = F(b) - F(a)
$

#bold[Fall 1:] $a, b >= 0$
$
mu_F ([a, b[) &= F(b) - F(a) \
&= mu ([0, b[) - mu ([0, a[) \
&= mu ([a, b[)
$
Denn es gilt 
$
mu ([a, b[) + mu ([0, a[) &= mu ([0, a[ union [a, b[) = mu ([0, b[)
$

#bold[Fall 2:] $a < 0, b >= 0$
$
mu_F ([a, b[) &= F(b) - F(a) \
&= mu ([0, b[) + mu ([a, 0[) \
&= mu ([a,0[ union [0, b[) \
&= mu ([a, b[)
$

#bold[Fall 3:] $a, b < 0$
$
mu_F ([a, b[) &= F(b) - F(a) \
&= - mu ([b, 0[) + mu ([a, 0[) \
&= - mu ([b, 0[) + mu ([a, b[ union [b, 0[) \
&= mu ([a, b[)
$

Damit ist $mu = mu_F$ gezeigt.

= Teilaufgabe d)

Damit $mu$ linksseitig stetig ist, soll für eine Folge $x_k, k in NN^*$ mit $x_k -> x$ gelten
$
lim_(k -> oo) F(x_k) = F(x)
$
#bold[Fall 1:] $x > 0$. Es reicht streng monoton wachsende Folgen mit positiven Folgegliedern und $x_n -> x > 0$ zu betrachten. Dann gilt
$
lim_(k -> oo) F(x_k) &= lim_(k -> oo) mu ([0, x_k [) \
&= sum_(k in NN^*, x_0=0) mu ([x_(k-1), x_k [) \
&=^(sigma"-additiv") mu (union.big_(k in NN^*, x_0=0) [x_(k -1), x_k [) \
&= mu ([0, x[) \
&= F(x)
$

#bold[Fall 2:] $x < 0$. Es reicht streng monoton wachsende Folgen mit negativen Folgegliedern und $x_n -> x < 0$ zu betrachten. Dann gilt 
$
lim_(k -> oo) F(x_k) &= - lim_(k -> oo) mu ([x_k, 0[) \
&= - sum_(k in NN^*, x_0=0) mu ([x_k, x_(k-1) [) \
&=^(sigma"-additiv") - mu (union.big_(k in NN^*, x_0=0) [x_k, x_(k-1) [) \
&= - mu ([x, 0[) \
&= F(x)
$

Für eine streng monoton wachsende Folge mit $x_n -> 0$ gilt 
$
lim_(x_n arrow.tr 0) F(x_n) = - lim_(x_n arrow.tr 0) mu ([x, 0[) = - mu (emptyset) = 0
$
Damit ist $F$ linksseitig stetig.
