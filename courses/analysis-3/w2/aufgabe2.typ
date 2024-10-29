#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [2],
  problem-number: [2],
  doc
)

#bold[a)]
$
Omega = { 1, 3, 4, 7 }, quad cal(E) = {{1, 3}, {3, 4}, {7}}
$

$
sigma(cal(E)) = cal(P)(Omega)
$

#bold[b)]
$
Omega = NN, quad cal(E) = cal(P)(2 NN)
$
$
sigma(cal(E)) = cal(E)
$

#bold[c)]
$
Omega = RR, quad cal(E) = { [k, k+2] | k in NN }
$
$
sigma(cal(E)) = { [k, k+n] | k,n in NN } union { [k, k+n[ | k,n in NN } union { ]k, k+n] | k,n in NN } union { ]k, k+n[ | k,n in NN } 
$

#bold[d)]
$
Omega = {1, 2, 3, 4}
$
$
cal(A)_1 = cal(P)({1, 2}), quad cal(A)_2 = cal(P)({3, 4})
$
