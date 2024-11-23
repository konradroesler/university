#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [6],
  problem-number: [2],
  doc
)

= Teilaufgabe a)

Zuerst das uneigentliche Riemann-Integral:

Wähle die Unterteilung:
$
cal(Z) = ((x_k)_(0<=k), (xi_k)_(1<=k)) quad "mit" quad x_k = root(alpha, k pi) quad "und" quad xi_k = root(alpha, pi/2+k pi)
$
Dann ist 
$
sum_(k = 1)^oo abs(x_k - x_(k-1)) g_alpha (xi_k) = sum_(k = 1)^oo (root(alpha, k pi) - root(alpha, (k-1) pi)) sin(root(alpha, pi/2 + k pi)^alpha) \
= sum_(k = 1)^oo (root(alpha, k pi) - root(alpha, (k-1) pi)) dot (-1)^(k-1)
$
Die Folge 
$
(root(alpha, k pi) - root(alpha, (k-1) pi)) dot (-1)^(k-1)
$
ist eine alternierende Nullfolge. Nach dem Reihenkonvergenzkriterium konvergiert 
$
sum_(k = 1)^oo (root(alpha, k pi) - root(alpha, (k-1) pi)) dot (-1)^(k-1)
$
#text(fill: red)[Problem: Feinheit]
