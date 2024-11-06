#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Humbuk],
  author: [Jon Doe],
  module-name: [Humbuk III],
  sheet-number: [-1],
  problem-number: [0],
  doc
)

#set heading(numbering: none)

Sei $Omega$ beliebig
$
ip(space,space): "Abb"(cal(P)(Omega), RR_0^+) times "Abb"(cal(P)(Omega), RR_0^+) -> RR, quad ip(mu, nu) := mu(Omega) dot nu(Omega)
$


== Symmetrie

Kommutativiät der Multiplikation auf $RR$

== Linearität
$
ip(mu + chi, nu) = (mu + chi)(Omega) dot nu(Omega) = (mu(Omega) + chi(Omega)) dot nu(Omega) \ = mu(Omega) dot nu(Omega) + chi(Omega) dot nu(Omega) = ip(mu, nu) + ip(chi, nu)
$

== Positiv definit
$
ip(x, x) = x(Omega)^2 >= 0
$
$
ip(x, x) = 0 <==> x(Omega)^2 = 0 <==> x(Omega) = 0 or Omega = emptyset 
$

= Orthogonale Dirac Maße


