#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 7,
  problem-number: 3,
  doc
)

$
macron(B)_1 (0) = {x in RR^(n) | norm(x)_M <= 1} wide norm(x)_M = max{abs(x_1), ..., abs(x_n)}
$

#subhead[abgeschlossen]

Sei $(x_k)_(k in NN)$ eine Folge mit $lim_(k -> oo) x_k = x$ und $x_k in macron(B)_1 (0)$.

Dann gilt $norm(x_k)_M <= 1$, also $max(abs(x_k_1), ..., abs(x_k_n)) <= 1$, folglich für alle $1 <= i <= k$ auch $abs(x_k_i) <= 1$. $(x_k)$ konvergiert, damit gilt $abs(x_i) <= 1$ und somit auch $max(abs(x_1), ..., abs(x_n)) <= 1$, also $norm(x)_M <= 1$. Es folgt $x in macron(B)_1 (0)$. 

$==>$ $macron(B)_1 (0)$ ist abgeschlossen

#subhead[beschränkt]

Seien $x, y in macron(B)_1 (0)$. Dann gilt
$
norm(x - y)_M <= norm(x)_M + norm(-y)_M <= 1+ 1 = 2
$
Es folgt
$
"diam"(macron(B)_1 (0)) = sup{norm(x - y) | x, y in macron(B)_1 (0)} <= 2 < oo
$
$==>$ $macron(B)_1 (0)$ ist beschränkt

Mit dem Satz von Heine-Borel folgt, dass $macron(B)_1 (0)$ kompakt ist.

