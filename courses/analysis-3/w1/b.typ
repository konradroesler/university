#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Teilaufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [1],
  problem-number: [b],
  doc
)

$
f: frak(P)(Omega) -> R, quad A -> chi_A
$

$f$ ist bijektiv.

#startproof

#bold[Injektiv:]

$
chi_A = chi_B ==> forall x in Omega: chi_A (x) = chi_B (x) \
==> forall x in Omega: x in A <==> x in B ==> A = B
$
Also ist $f$ injektiv.

#bold[Surjektiv:]

Sei $g in f(frak(P)(Omega))$ eine Funktion. Sei die Menge $B subset Omega$ folgendermaßen definiert: 
$
forall x in Omega: (g(x) = 1 ==> x in B) and (g(x) = 0 ==> x in.not B)
$
Per Konstruktion gilt dann $f(B) = chi_B = g$. Somit ist $f$ surjektiv.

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
