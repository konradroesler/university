#import "../../utils/utils.typ": *
#import "../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Teilaufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [1],
  problem-number: [b],
  doc
)

$
f: cal(P)(Omega) -> R, quad A -> chi_A
$

$f$ ist bijektiv.

#startproof

#bold[Injektiv:]

$
chi_A = chi_B ==> forall x in Omega: chi_A (x) = chi_B (x) \
==> forall x in Omega: (x in A <==> x in B) or (x in Omega without A <==> x in Omega without B) \
==> forall x in Omega: x in A <==> x in B ==> A = B
$
Also ist $f$ injektiv.

#bold[Surjektiv:]

Sei $g$ eine Funktion und $B subset R$ eine Menge. Für alle $x in Omega$: wenn $g(x) = 1$, dann ist $x in B$ und wenn $g(x) = 0$, dann ist $x in.not B$.

Per Konstruktion gilt dann $f(B) = f = chi_B$. Somit ist $f$ surjektiv.

Damit ist $f$ bijektiv.

#endproof

$
chi_(A symdif B) = chi_A oplus chi_B
$

#startproof

Fallunterscheidung: 

Fall 1: $x in A and x in B$
$
chi_(A symdif B) (x) = 0, (chi_A oplus chi_B)(x) = chi_A (x) + chi_B (x) = 1 + 1 = 0
$

Fall 2: $x in A and x in.not B$
$
chi_(A symdif B) (x) = 1, (chi_A oplus chi_B)(x) = 1 
$

Fall 3: $x in.not A and x in B$
$
chi_(A symdif B) (x) = 1, (chi_A oplus chi_B)(x) = 1
$

Fall 4: $x in.not A and x in.not B$
$
chi_(A symdif B) (x) = 0, (chi_A oplus chi_B)(x) = 0
$

#endproof

$
chi_(A sect B) = chi_A otimes chi_B
$

#startproof

Fall 1: $x in A and x in B$
$
chi_(A sect B) (x) = 1, (chi_A otimes chi_B)(x) = chi_A (x) dot chi_B (x) = 1 dot 1 = 1
$

Fall 2: $x in A and x in.not B$
$
chi_(A sect B) (x) = 0, (chi_A otimes chi_B)(x) = 0
$
 
Fall 3: $x in.not A and x in B$
$
chi_(A sect B) (x) = 0, (chi_A otimes chi_B)(x) = 0
$

Fall 4: $x in.not A and x in.not B$
$
chi_(A sect B) (x) = 0, (chi_A otimes chi_B)(x) = 0
$
#endproof
