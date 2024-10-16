#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 8,
  problem-number: 2,
  doc
)

#set quote(block: true)
#show quote: set align(center)
#show quote: set pad(x: 5mm)
Sei $v_1 = p^0 = 1$. 

$
w_1 = norm(v_1)^(-1) v_1 = 1/sqrt(ip(1, 1)) = (integral_(-1)^1 d x)^(-1/2) = 2^(-1/2) = sqrt(2)/2
$
Also $w_1 = sqrt(2)/2$.
$
tilde(w)_2 = v_2 - sum_(k = 1)^1 ip(v_2, w_k) w_k = x - ip(x, sqrt(2)/2) sqrt(2)/2 = x - sqrt(2)/2 dot integral_(-1)^1 x dot sqrt(2)/2 = x - 1/2 [1/2 x^2]_(-1)^1 = x 
$
Dann ist 
$
w_2 = norm(tilde(w)_2)^(-1) tilde(w)_2 = x dot (integral_(-1)^1 x^2 d x)^(-1/2) = x dot ([1/3 x^3]_(-1)^1)^(-1/2) = sqrt(3)/sqrt(2) dot x
$
Also ist $w_2 = sqrt(3)/sqrt(2) dot x$.
$
tilde(w)_3 = v_3 - sum_(k = 1)^2 ip(v_3, w_k) w_k = v_3 - ip(v_3, w_1) w_1 - ip(v_3, w_2) w_2 \
= x^2 - ip(x^2, sqrt(2)/2) sqrt(2)/2 - ip(x^2, sqrt(3)/sqrt(2) dot x) (sqrt(3)/sqrt(2) dot x) \
= x^2 - 1/2 integral_(-1)^1 x^2 - 3/2  x dot integral_(-1)^1 x^3 = x^2 - 1/2 [1/3 x^3]_(-1)^1 - 3/2 x dot [1/4 x^4]_(-1)^1 \
= x^2 - 1/3
$
Dann ist 
$
w_3 = norm(tilde(w)_3)^(-1) tilde(w)_3 = (x^2 - 1/3) dot (integral_(-1)^1 (x^2 -1/3)^2 )^(-1/2) \
= (x^2 - 1/3) dot (integral_(-1)^1  x^4 - 2/3 x^2 + 1/9)^(-1/2) = (x^2 - 1/3) dot ([1/5 x^5 - 2/9 x^3 + x/9]_(-1)^1)^(-1/2) \
= (x^2 - 1/3) dot (8/45 )^(-1/2) = sqrt(45)/sqrt(8) dot (x^2 -1/3)
$
Also $w_3 = sqrt(45)/sqrt(8) (x^2- 1/3)$.
$
tilde(w)_4 = v_4 - sum_(k = 1)^3 ip(v_4, w_k) w_k = v_4 - ip(v_4, w_1) w_1 - ip(v_4, w_2) w_2 - ip(v_4, w_3) w_3 \
= x^3 - ip(x^3, sqrt(2)/2) sqrt(2)/2 - ip(x^3, sqrt(3)/sqrt(2) dot x) dot (sqrt(3)/sqrt(2) dot x) - ip(x^3, sqrt(45)/sqrt(8) dot (x^2-1/3) ) dot sqrt(45)/sqrt(8) (x^2- 1/3)
$
Wir rechnen die Terme einzeln aus
$
ip(x^3, sqrt(2)/2) sqrt(2)/2 = 1/2 [1/4 x^4]_(-1)^1 = 0
$
$
ip(x^3, sqrt(3)/sqrt(2) dot x) dot (sqrt(3)/sqrt(2) dot x) = 3/2 x dot integral_(-1)^1 x^4 = 3/5 x
$
$
ip(x^3, sqrt(45)/sqrt(8) dot (x^2 - 1/3)) dot sqrt(45)/sqrt(8) (x^2 - 1/3) = 0
$
Also
$
tilde(w)_4 = x^3 - 3/5 x
$
Dann ist
$
w_4 = norm(tilde(w)_4)^(-1) tilde(w)_4 = (integral_(-1)^1 (x^3 - 3/5x)^2)^(-1/2) dot (x^3 - 3/5 x) \
= (integral_(-1)^1 x^6 - 6/5 x^4 + 9/25 x^2)^(-1/2) dot (x^3 - 3/5x) \ = ([1/7 x^7 - 6/25 x^5 + 9/75 x^3]_(-1)^1)^(-1/2) dot (x^3 - 3/5 x) = sqrt(175)/sqrt(8) dot (x^3 - 3/5 x)
$
Also $w_4 = sqrt(175)/sqrt(8) dot (x^3 - 3/5 x)$.

Damit erhalten wir für die Orthonormalbasis
$
C:={sqrt(2)/2,sqrt(3/2) dot x,sqrt(45/8) (x^2-1/3),sqrt(175/8) (x^3-3/5 x)}
$
