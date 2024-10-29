#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [2],
  problem-number: [1],
  doc
)

#bold[a)]
$
cal(A)_1 = { A in cal(P)(Omega) | A "endlich oder" Omega without A "endlich" }
$

#bold[A1)]

$cal(A)_1$ ist nicht leer da $Omega without Omega = emptyset$ endlich ist.

#bold[A2)]

Sei $A in cal(A)_1$, dann ist $A$ endlich oder $Omega without A$ ist endlich. Ist $Omega without A$ endlich, dann ist $Omega without A in cal(A)_1$. Ist $Omega without A$ nicht endlich, dann ist $A$ endlich und $Omega without (Omega without A)$ muss endlich sein. Es gilt 
$
Omega without (Omega without A) = Omega sect A 
$
und da $A$ endlich ist, muss auch $Omega sect A$ endlich sein.

#bold[A3)]

Seien $A_1, A_2 in cal(A)_1$. Sind $A_1$ und $A_2$ endlich, dann ist auch $A_1 union A_2$ endlich. Es gilt 
$
(Omega without A_1) sect (Omega without A_2) = Omega without (A_1 union A_2)
$
Ist $A_1$ endlich und $A_2$ unendlich, dann ist $Omega without A_2$ endlich und somit auch $(Omega without A_1) sect (Omega without A_2)$ endlich, damit ist $Omega without (A_1 union A_2)$ endlich. Also gilt $A_1 union A_2 in cal(A)_1$. Für den Fall $A_1$ unendlich und $A_2$ endlich analog.

Sind sowohl $A_1$ als auch $A_2$ unendlich, so sind $Omega without A_1$ und $Omega without A_2$ endlich und wie oben dann auch $Omega without (A union B)$. In jedem Falle ist $A_1 union A_2 in cal(A)_1$.

Dies kann man induktiv für jede abzählbare Vereinigung fortführen. Damit ist $cal(A)_1$ stabil bezüglich der abzählbaren Vereinigung.

Da alle 3 Axiome der $sigma$-Algebra erfüllt sind ist $cal(A)_1$ eine $sigma$-Algebra.

#bold[b)]
$
A_2 = { (A sect B) union (A' sect (Omega without B)) | A, A' in cal(A) } 
$

#bold[1)]

$A_2$ ist nicht leer, denn für $A = emptyset in cal(A)$ und $A' = Omega in cal(A)$ und eine beliebiges $B in cal(P)(Omega)$ gilt 
$
(emptyset sect B) union (Omega sect (Omega without B)) = B union (Omega without B) = B
$

#bold[2)]

Sei $C in cal(A)_2$, das heißt es gibt $A, A' in cal(A), B in cal(P)(Omega)$ mit 
$
C = (A sect B) union (A' sect (Omega without B))
$
Dann ist
$
Omega without C &= Omega without ((A sect B) union (A' sect (Omega without B))) \
&= (Omega without (A sect B)) sect (Omega without (A' sect (Omega without B))) \
&= ((Omega without A) union (Omega without B)) sect ((Omega without A') union (Omega without (Omega without B))) \ 
&= ((Omega without A) union (Omega without B)) sect ((Omega without A') union B) \
$

#bold[3)]

Gegenbeispiel:

Sei $Omega = {1, 2}, space Omega' = {3}, space cal(A)' = cal(P)(Omega')$ und $T(1) = 3$. Dann gilt 
$
T^(-1) (cal(A)') = { T^(-1) (emptyset), T^(-1) ({3}) = { emptyset, {1} }
$
da $Omega in.not T^(-1) (cal(A)')$, ist $T^(-1) (cal(A)')$ keine Mengenalgebra und somit auch keine $sigma$-Algebra.
