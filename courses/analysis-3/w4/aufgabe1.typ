#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [4],
  problem-number: [1],
  doc
)

Wir zeigen per Gegenbeispiel, dass $eta$ kein äußeres Maß ist.

Uns bereitet die $sigma$-Subadditivität Probleme.

Für $(A_k) in cal(P)(RR^n)$ soll gelten
$
eta(union.big_(k in NN^*) A_k) = lambda^n (overline(union.big_(k in NN^*) A_k)) = lambda^n (union.big_(k in NN^*) overline(A_k)) = sum_(k in NN^*) lambda^n (overline(A_k)) = sum_(k in NN^*) eta(A_k)
$

Sei $A_k = {q_k}$ wobei $q_k$ die $k$-te mit dem Cantorschen Diagonalverfahren abgezählte rationale Zahl ist. Dann gilt 
$
union.big_(k in NN^*) A_k = QQ
$
und
$
union.big_(k in NN^*) overline(A_k) = QQ
$
weiterhin ist 
$
overline(QQ) = RR
$
also gilt
$
lambda^n (overline(union.big_(k in NN^*) A_k)) = lambda^n (RR) = oo != 0 = lambda^n (QQ) = lambda^n (union.big_(k in NN^*) overline(A_k))
$

Damit ist die $sigma$-Subadditivität verletzt und $eta$ ist kein äußeres Maß.
