#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [6],
  problem-number: [3],
  doc
)

Betrachte die Funktionen 
$
F = { f in cal(L)^1 (RR^n) | f = sum_(k = 1)^m c_k chi_Q_k "mit" c_k in QQ, Q_k in frak(Q)(RR^n), m in NN }
$
wobei
$
frak(Q)(RR^n) = { times.big_(i = 1)^n \[a_i, b_i\[ space | n in NN, a_i, b_i in QQ } 
$
Diese Menge ist abzählbar, $times.big_(k = 1)^m (QQ times frak(Q)(QQ^n))$ ist eine endlich Anwendung des kartesischen Produktes abzählbarer Mengen und deswegen wieder abzählbar und 
$
(c_1, Q_1) times ... times (c_m, Q_m) arrow.bar sum_(k = 1)^m c_k Q_k
$
ist eine surjektive Abbildung.

$QQ^n$ liegt dicht in $RR^n$, also gilt $angle.l frak(Q)(QQ^n) angle.r^sigma = frak(Q)(RR^n)$. Dann können wir mit 48.6 und 48.9 aussagen, dass $F = cal(T)_0 (QQ^n)$ dicht in $cal(L)^1 (RR^n)$ bezüglich $norm(space)_(cal(L)^1)$ liegt.
