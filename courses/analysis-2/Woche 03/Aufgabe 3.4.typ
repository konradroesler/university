#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 3,
  problem-number: 4,
  doc
)

$
d_M (A, B) = max{sup_(a in A) {inf_(b in B) d(a, b)}, sup_(b in B) {inf_(a in A) d(a, b)}} 
$

#subhead[M1]

$
d_M (A, B) = 0 <==> max{sup_(a in A) {inf_(b in B) d(a, b)}, sup_(b in B) {inf_(a in A) d(a, b)}} = 0 \
<==> sup_(a in A) {inf_(b in B) d(a, b)} = sup_(b in B) {inf_(a in A) d(a, b)} = 0 \
<==> forall a in A: exists b in B: d(a, b) = 0 and forall b in B: exists a in A: d(a, b) = 0 \
<==> forall a in A: exists b in B: a = b and forall b in B: exists a in A: a = b \ 
<==> A = B
$

#subhead[M2]

$
d_M (A, B) = max{sup_(a in A) {inf_(b in B) d(a, b)}, sup_(b in B) {inf_(a in A) d(a, b)}} \
= max{sup_(a in A) {inf_(b in B) d(b, a)}, sup_(b in B) {inf_(a in A) d(b,a)}} = max{sup_(b in B) {inf_(a in A) d(b, a)}, sup_(a in A) {inf_(b in B) d(b,a)}}  \
= d_M (B, A)
$

#subhead[M3]

$
d_M (A, C) <= d_M (A, B) + d_M (B, C) \
<==> max{sup_(a in A) {inf_(c in C) d(a, c)}, sup_(c in C) {inf_(a in A) d(a, c)}} \ 
<= max{sup_(a in A) {inf_(c in C) d(a, b) + d(b, c)}, sup_(c in C) {inf_(a in A) d(a, b) + d(b, c)}} \ 
<= max{sup_(a in A) {inf_(c in C) d(a, b)} + sup_(a in A) {inf_(c in C) d(b, c)}, sup_(c in C) {inf_(a in A) d(a, b)} + sup_(c in C) {inf_(a in A) d(b, c)}} \ 
<= max{sup_(a in A) {inf_(b in B) d(a, b)}, sup_(b in B) {inf_(a in A) d(a, b)}} + max{sup_(b in B) {inf_(c in C) d(b, c)}, sup_(c in C) {inf_(b in B) d(b, c)}} \
= max{sup_(a in A) {inf_(b in B) d(a, b)} + sup_(b in B) {inf_(c in C) d(b, c)}, sup_(a in A) {inf_(b in B) d(a, b)} + sup_(c in C){inf_(b in B) d(b, c)}, \
sup_(b in B) { inf_(a in A) d(a, b)} + sup_(b in B) {inf_(c in C) d(b, c)}, sup_(b in B) {inf_(a in A) d(a, b)} + sup_(c in C) {inf_(b in B) d(b,c)}}
$

#subhead[Interpretation]

Die Hausforff-Metrik misst den Abstand zwischen zwei abgeschlossenen, beschränkten und nichtleeren Teilmengen des metrischen Standardraums. Ein Punkt $b in B$ hat ein geringen Abstand zu so einer Menge $A$, wenn es ein Punkt $a in A$ gibt, sodass der Abstand zwischen $b$ und $a$ gering ist. Die Menge $B$ hat einen geringen Abstand zu $A$ wenn der größte Abstand von allen Punkten $b in B$ zu $A$ gering ist.
