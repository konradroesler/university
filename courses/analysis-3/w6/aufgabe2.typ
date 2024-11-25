#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler], module-name: [Analysis III],
  sheet-number: [6],
  problem-number: [2],
  doc
)

= Teilaufgabe a)

$
integral_0^oo dd(x) g_alpha (x) = integral_0^oo dd(x) sin(x^alpha) \
= sum_(k = 0)^oo integral_(k pi)^((k+1) pi) dd(x) sin(x^alpha)
$
Substitution: $u = x^alpha ==> dv(u, x) = alpha x^(alpha-1) ==> dd(x) = dd(u)/(alpha u^((alpha-1)/alpha))$
$
integral_0^oo dd(u) sin(u) 1/(alpha u^((alpha -1)/alpha)) = sum_(k = 0)^oo integral_(k pi)^((k+1) pi) dd(u) sin(u) 1/(alpha u^((alpha-1)/alpha))
$
Um das Leibnitz-Kriterium anzuwenden bleibt zu zeigen, dass die Folge
$
a_k = integral_(k pi)^((k+1) pi) dd(u) sin(u) 1/(alpha u^((alpha-1)/alpha))
$
alternierend und im Betrag monoton fallend ist.

$
abs(a_k) = abs(integral_(k pi)^((k+1) pi) dd(u) sin(u) 1/(alpha u^((alpha-1)/alpha))) >= 1/(alpha ((k+1)pi)^((alpha-1)/alpha)) abs(integral_(k pi)^((k+1) pi) dd(u) sin(u)) \
= 1/(alpha ((k+1) pi)^((alpha-1)/alpha)) abs(integral_((k+1) pi)^((k+2) pi) dd(u) sin(u)) >= abs(integral_((k+1) pi)^((k+2) pi) dd(u) sin(u) 1/(alpha u^((alpha-1)/alpha))) = abs(a_(k+1))
$
Damit ist $abs(a_k)$ monoton fallend. 
$
0<a_k = integral_(k pi)^((k+1)pi) dd(u) sin(u) 1/(alpha u^((alpha-1)/alpha)) = c_1 integral_(k pi)^((k+1) pi) dd(u) sin(u) \
= - c_1 integral_((k+1) pi)^((k+2) pi) dd(u) sin(u)  = - c_1 c_2 integral_((k+1) pi)^((k+2) pi) dd(u) sin(u) 1/(alpha u^((alpha-1)/alpha)) = - c_1 c_2 a_(k+1)
$
Wobei $c_1, c_2 in RR^+$. Diese können wir finden, da $1/(alpha u^((alpha-1)/alpha)) > 0$ für alle $u in RR$ gilt. Also ist $a_k$ alternierend.

Damit konvergiert die Reihe, $g_alpha$ ist also uneigentlich Riemann-integrierbar.

Damit $g_alpha$ auch Lebesgue-integrierbar ist, muss
$
integral g_alpha_+ dd(x) < oo quad "und" quad integral g_alpha_- dd(x) < oo
$
Aber 
$
integral g_alpha_+ (x) dd(x) = sum_(k = 0)^oo integral_(2 k pi)^((2k+1) pi) dd(u) sin(u) 1/(alpha u^((alpha-1)/alpha)) \
>= sum_(k = 0)^oo 1/(alpha ((2k+1) pi)^((alpha-1)/alpha)) integral_(2 k pi)^((2k+1) pi) dd(u) sin(u) \
= sum_(k = 0)^oo 1/(alpha ((2k+1) pi)^((alpha-1)/alpha))
$
Sei $beta := (alpha-1)/alpha$. Dann ist $beta < 1$ und die Reihe
$
sum_(k = 0)^oo 1/(alpha ((2k+1) pi)^beta)
$
divergiert. Damit ist $g_alpha$ nicht Lebesgue-integrierbar.
