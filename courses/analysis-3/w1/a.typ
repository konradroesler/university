#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Teilaufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [1],
  problem-number: [a],
  doc
)

#startproof

$(R, oplus)$ ist eine ablesche Gruppe.

#startproof

#bold[Kommutativität:] Sei $f, g in h$
$
(f oplus g)(x) = f(x) + g(x) = g(x) + f(x) = (g oplus f)(x)
$

#bold[Abgeschlossenheit:] Sei $f, g in R$. $f oplus g$ soll auch in $R$ liegen. Dazu muss für alle $x in Omega$ gelten, dass $(f oplus g)(x) in FF_2$ gilt. 

$
(f oplus g)(x) = f(x) + g(x) = 0 + 0 or 0 + 1 or 1 + 0 or 1 + 1 = 0 or 1
$

#bold[Assoziativität:] Sei $f, g, h in R$
$
((f oplus g) oplus h)(x) &= (f oplus g)(x) + h(x) \ 
&= (f(x) + g(x)) + h(x) \
&= f(x) + (g(x) + h(x)) \
&= f(x) + (g oplus h)(x) \ 
&= (f oplus (g oplus h))(x)
$

#bold[Neutrales Element:] Für $e(x) = 0$ gilt für alle $f in R$
$
(f oplus e)(x) = f(x) + e(x) = f(x) + 0 = f(x) = 0 + f(x) = e(x) + f(x) = (e oplus f)(x)
$

#bold[Inverses Element:] Für $f in R$ gilt
$
(f oplus f)(x) = f(x) + f(x) = e(x)
$
Da für $f(x) = 0$ gilt: $f(x) + f(x) = 0 + 0 = 0$ und für $f(x) = 1$ gilt $f(x) + f(x) = 1 + 1 = 0$.

#endproof

$(R, otimes)$ ist ein abelscher Monoid.

#startproof

#bold[Kommutativität:] Folgt aus der Kommutativität der Multiplikation auf $FF_2$, analog zur Addition.

#bold[Abgeschlossenheit:] Folgt aus der Abgeschlossenheit der Multiplikation auf $FF_2$, analog zur Addition.

#bold[Assoziativität:] Folgt aus der Assoziativität der Multiplikation auf $FF_2$, analog zur Addition.

#bold[Neutrales Element:] Sei $e(x) = 1$ und $f in R$. Dann gilt 
$
(e otimes f)(x) = e(x) dot f(x) = 1 dot f(x) = f(x) = f(x) dot 1 = f(x) dot e(x) = (f otimes e)(x)
$

#endproof

#bold[Distributiviät:] Seien $f, g, h in R$.
$
(f otimes (g oplus h))(x) &= f(x) dot (g oplus h)(x) \
&= f(x) dot (g(x) + h(x)) \
&= f(x) dot g(x) + f(x) dot h(x) \
&= (f otimes g)(x) + (f otimes h)(x) \
&= ((f otimes g) oplus (f otimes h))(x) 
$

Damit ist $(R, oplus, otimes)$ ein abelscher Ring mit Einslement.
#endproof
