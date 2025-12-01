#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler], module-name: [Analysis III],
  sheet-number: [8],
  problem-number: [2],
  doc
)

= Teilaufgabe b)

$
[L_1, L_2 compose L_3] = L_1 L_2 L_3 - L_2 L_3 L_1 \
= L_1 L_2 L_3 - L_2 L_1 L_3 + L_2 L_1 L_3 - L_2 L_3 L_1 \
= [L_1, L_2] compose L_3 + L_2 compose [L_1, L_3]
$

= Teilaufgabe c)

Wir skizzieren die Rechnung hier in verkürzter schreibweise mit $L_i corres i$, d.h. $123 corres L_1 L_2 L_3$.

Dann gilt 
$
[[1, 2], 3] + [[2, 3], 1] + [[3, 1], 2] = [12-21, 3] + [23-32, 1] + [31-13, 2] \
= (12-21)3 - 3(12-21) + (23-32)1 - 1(23-32) + (31-13)2 - 2(31-13) \
= 123 - 213 - 312 + 321 + 231 - 321 - 123 + 132 + 312 - 132 -231 + 213 \
= 0
$

= Teilaufgabe d)

Betrachte zunächst $L_1 = a diff_i = a diff_i$ mit der Ordnung 1 und $L_2 = b diff^p$ mit der Ordnung $k$. Für diese gilt 
$
[L_1, L_2] = L_1 L_2 - L_2 L_1 = a pdv(b, x_i) diff^p + a b diff_i diff^p - b diff^p a diff_i - b a diff^p diff_i
$
Es gilt $diff^p diff_i = diff_i diff^p$ und damit 
$
= a pdv(b, x_i) diff^p - b diff^p a diff_i 
$
Damit hat $[L_1, L_2]$ die Ordnung $k = k+1-1$.

Mittels Induktion über die Ordnung von $L_1$ wird gezeigt, dass für $L_1 = a diff^q$ und $L_2 = b diff^p$ mit den Ordnung $l$ und $l$ gilt, dass die Ordnung von $[L_1, L_2]$ maximal $k + l -1$ ist. 

Betrachten wir nun den allgemeinen Fall $L_1 = sum_(abs(p) <= k) a_p diff^p$, $L_2 = sum_(abs(q) <= k) b_q diff^q$, so erhalten wir 
$
[L_1, L_2] = L_1 L_2 - L_2 L_1 \
= (sum_(abs(p)<k) a_p diff^p + sum_(abs(p)=k) a_p diff^p) compose (sum_(abs(q)<l) b_q diff^q) + sum_(abs(q) = l) b_q diff^q) - (sum_(abs(q)<l) b_q diff^q) + sum_(abs(q) = l) b_q diff^q) compose (sum_(abs(p)<k) a_p diff^p + sum_(abs(p)=k) a_p diff^p) \
= sum_(abs(p)<k) sum_(abs(q)<l) (a_p diff^p) compose (b_q diff^q) +  sum_(abs(p)=k) sum_(abs(q)<l) (a_p diff^p) compose (b_q diff^q) + sum_(abs(p)<k) sum_(abs(q)=l) (a_p diff^p) compose (b_q diff^q) + sum_(abs(p)=k) sum_(abs(q)=l) (a_p diff^p) compose (b_q diff^q) \ -sum_(abs(p)<k) sum_(abs(q)<l) (b_q diff^q) compose (a_p diff^p) -sum_(abs(p)=k) sum_(abs(q)<l) (b_q diff^q) compose (a_p diff^p)-sum_(abs(p)<k) sum_(abs(q)=l) (b_q diff^q) compose (a_p diff^p)-sum_(abs(p)=k)sum_(abs(q)=l) (b_q diff^q) compose (a_p diff^p)
$
Wir haben gezeigt, das die Ordnung von 
$
sum_(abs(p)=k) sum_(abs(q)=l) (a_p diff^p) compose (b_q diff^q) - sum_(abs(q)=l) (b_q diff^q) compose (a_p diff^p)
$
maximal $k+l-1$ ist.

Für alle weiteren Summen ist die Aussage wahr, da die Komposition von linearen Differentialoperatoren $L$ und $L'$ der Ordnung $m$ und $n$ maximal $m+n$ ist, und in jeder Summe mindestens $abs(p)<k$ oder $abs(p)<l$ gilt, wobei $abs(p)$ und $abs(q)$ jeweils gleich der Ordnung ist.

Damit ist die Ordnung aller Summen maximal $k+l-1$ und somit ist die Ordnung von $[L_1, L_2]$ auch maximal $k+l-1$.

