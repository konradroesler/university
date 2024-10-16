#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra  II\*],
  sheet-number: 5,
  problem-number: 1,
  doc
)

= Teilaufgabe i
Per Aufgabenstellung gilt $A B= B A$. Wir bezeichnen die in der Aufgabenstellung gegebene Abbildung mit 

Sei $lambda in L$ ein Eigenwert von $A$ und $v$ ein beliebiger Eigenvektor im dazugehörigen Eigenraum. Dann gilt:
$ A (B v)= A B v=B A v=B (A v)=f(A v)=f(lambda v)=B lambda v = lambda (B v) $
Hieraus folgt, dass $f(v)=B v in Eig(A,lambda)$ gilt. Somit sind die Eigenräume von $A$ invariant unter der Abbildung $f$. #endproof

= Teilaufgabe ii

Sei $f$ die eindeutig bestimmte, zur Matrix $B$ zugehörige endlichdimensionale lineare Abbildung. Da $B$ diagonalisierbar ist, existiert eine Basis $C$ von $f$, welche aus (paarweise linear unabhängigen) Eigenvektoren von $f$ besteht. 

Aus Teilaufgabe i wissen wir, dass $f(v)$ ein Eigenvektor von $A$ zum Eigenwert $lambda$ ist, falls $v$ ein Eigenvektor von $A$ zum Eigenwert $lambda$ ist. Aus der Invarianz folgt jedoch auch, dass für eine Basis ${v_1,dots,v_i}in Eig(A,lambda)$ die Menge ${f(v_1),dots,f(v_i)}$ eine Basis der Eigenraums von $lambda$ bezüglich $A$ ist. Daher genügt es, die Aussage für die Basis ${f(v_1),dots,f(v_i)} in Eig(A,lambda)$ zu beweisen.

Wir wissen aus der Diagonalisierbarkeit von $B$ und Satz 2.2, dass wir jedes solches $f(v)$ als Linearkombination von Eigenvektoren aus der Basis von $f$ darstellen können. Per Definition eines Eigenvektors ist jeder dieser Eigenvektoren aus der Basis von $f$ Element von einem Eigenraum von $f$ zu einem nicht näher bekannten Eigenwert $mu_i$. Da dies unabhängig vom konkret gewählten $f(v) in Eig(A, lambda)$ gilt, folgt:

$ Eig(A,lambda) subset.eq Eig(B,mu_1)+dots+Eig(B,mu_l) $
Man überlegt sich mit elementarer Mengenlehre, dass das Ersetzen eines jeden zu $B$ zugehörigen Eigenraums mit dem Schnitt von genau diesem Eigenraum mit $Eig(A,lambda)$ die Aussage unverändert lässt, sodass gilt:
$ Eig(A,lambda) subset.eq (Eig(B,mu_1) sect Eig(A,lambda))+dots+(Eig(B,mu_l) sect Eig(A,lambda)) $

Ferner überlegt man sich, dass (ganz unabhängig von den Eigenschaften der Eigenräume von $B$) aufgrund der Definition des Schnittes und der Summe von Mengen gilt:
$  Eig(B,mu_1)sect Eig(A,lambda)+dots+Eig(B,mu_l) sect  Eig(A,lambda) subset.eq Eig(A,lambda) $

Somit folgt insgesamt:
$ Eig(A,lambda)= (Eig(B,mu_1) sect Eig(A,lambda))+dots+(Eig(B,mu_l) sect Eig(A,lambda)) $

Nach Lemma 1.8 gilt:
  $ "Eig"(B, mu_i) sect limits(sum_(j = 1)^l)_(j != i) "Eig"(B, mu_j) = {0} wide forall i = 1, ..., m $
Es folgt direkt, da der Nullvektor auch in dem Eigenraum von $A$ bezüglich eines beliebigen Eigenwerts enthalten ist, dass gilt:
  $ "Eig"(B, mu_i) sect Eig(A,lambda) sect limits(sum_(j = 1)^l)_(j != i) ("Eig"(B, mu_j) sect Eig(A,lambda)) = {0} wide forall i = 1, ..., m $

Daher kann man an dieser Stelle die direkte Summe anwenden. Somit folgt:
$ Eig(A,lambda)= (Eig(B,mu_1) sect Eig(A,lambda)) plus.circle dots plus.circle(Eig(B,mu_l) sect Eig(A,lambda)) $ #endproof

= Teilaufgabe iii

Wir beweisen die Hin- und Rückrichtung seperat:
== Rückrichtung
Es existieren $T,T^(-1),D_A,D_B$, die die Anforderungen der Aufgabenstellung erfüllen. 

Es gilt $D_A D_B=D_B D_A$. 

Beweis:
$ mat(a_(11) b_(11),0, dots, 0; 0, a_22 b_(22), dots, 0; dots.v,dots.v,dots.down,dots.v;0,0,dots, a_(n n) b_(n n))=mat(a_(11) b_(11),0, dots, 0; 0, a_22 b_22, dots, 0; dots.v,dots.v,dots.down,dots.v;0,0,dots, a_(n n) b_(n n)) $
$ ==> mat(a_(11),0, dots, 0; 0, a_22, dots, 0; dots.v,dots.v,dots.down,dots.v;0,0,dots, a_(n n))dot mat(b_(11),0, dots, 0; 0, b_22, dots, 0; dots.v,dots.v,dots.down,dots.v;0,0,dots, b_(n n))=mat(b_(11),0, dots, 0; 0, b_22, dots, 0; dots.v,dots.v,dots.down,dots.v;0,0,dots, b_(n n))dot mat(a_(11),0, dots, 0; 0, a_22, dots, 0; dots.v,dots.v,dots.down,dots.v;0,0,dots, a_(n n)) $
$ ==> D_A D_B=D_B D_A checkmark $

Somit können wir insgesamt folgern:
$ [A,B]=A B-B A=T D_A T^(-1) T D_B T^(-1)-T D_B T^(-1) T D_A T^(-1) $$ =T D_A D_B T^(-1)-T D_B D_A T^(-1)=
 T D_A D_B T^(-1)-T D_A D_B T^(-1)=0  $#endproof


/*== Hinrichtung
Es gilt $A B= B A$. Da $A$ und $B$ diagonalisierbar sind, existieren Diagonalmatrizen $D_A$ und $D_B$ sowie die Matrizen $S,T in G L_n (K)$, sodass gilt: $A=S^(-1) D_A S$ und $B=T D_B T^(-1)$. Seien $S,T$ o.B.d.A. (aufgrund der bewiesenen Kommutativität von Diagonalmatrizen) keine von der Einheitsmatrix verschiedene Diagonalmatrizen. Es folgt, dass gilt:
$ S^(-1) D_A S T D_B T^(-1)=T D_B T^(-1) S^(-1) D_A S $
$ ==> D_A S T D_B =S T D_B T^(-1) S^(-1) D_A S T $
$ ==> D_A (S T) D_B= (S T) D_B (S T)^(-1) D_A (S T) $
$ ==> (S T)^(-1) D_A (S T) D_B=D_B (S T)^(-1)D_A (S T) $
$ ==> (S T)^(-1) D_A (S T) D_B D_A^(-1)=D_B (S T)^(-1)D_A (S T) D_A^(-1) $
$ ==> D_B=D_B (S T)^(-1)D_A (S T) D_A^(-1) $
$ ==> D_B D_A=D_B (S T)^(-1)D_A (S T) D_A^(-1) D_A $
$ ==> D_A=(S T)^(-1)D_A (S T) $
$ ==> (S T) D_A=D_A (S T) $
$ ==> T D_A T^(-1)=S^(-1) D_A S=A $

Neu
== Hinrichtung
#text(fill: green,[Also ich habe kurz eine andere Lösung überflogen und diese hat es irgendwie geschafft, den Aufgabenteil b mit ins Spiel zu bringen... also falls man da einen Zusammenhang sehen sollte])

Es gilt $A B= B A$. Da $A$ und $B$ diagonalisierbar sind, existieren Diagonalmatrizen $D_A$ und $D_B$ sowie die Matrizen $S,T in G L_n (K)$, sodass gilt: $A=S^(-1) D_A S$ und $B=T^(-1) D_B T$. Es folgt, dass gilt:
$ S^(-1) D_A S T^(-1) D_B T=T^(-1) D_B T S^(-1) D_A S $
$ ==> T S^(-1) D_A S T^(-1) D_B=D_B T S^(-1) D_A S T^(-1) $
Wir wissen, dass die von der Nullmatrix verschiedene Diagonalmatrix $D_A$ in der General Linear Group liegt und somit ihre Inverse $D_A^(-1)$ wohldefiniert ist. Natürlich ist die inverse Matrix zur Diagonalmatrix auch eine Diagonalmatrix. Somit multiplizieren wir diese von rechts an unsere Gleichung ran:
$ T S^(-1) D_A S T^(-1) D_B D_A^(-1)=D_B T S^(-1) D_A S T^(-1) D_A^(-1) $
Aus dem Beweis der Rückrichtung wissen wir auch, dass gilt: $D_B D_A^(-1)=D_A^(-1) D_B$. Es folgt:
$ T S^(-1) D_A S T^(-1) D_A^(-1) D_B=D_B T S^(-1) D_A S T^(-1) D_A^(-1) $
$ ==> ((S T^(-1))^(-1) D_A) ((S T^(-1)) D_A^(-1)) D_B=D_B T S^(-1) D_A S T^(-1) D_A^(-1) $
#text(fill: purple, [Achtung: Möglicherweise sehr illegaler Schritt])
$ ==> D_B=D_B T S^(-1) D_A S T^(-1) D_A^(-1) $
$ ==> D_A=T S^(-1) D_A S T^(-1) $
$ ==> T^(-1) D_A T=S^(-1) D_A S $
$ ==> T=S $
Dies ist die zu beweisende Aussage. $checkmark$ */

== Hinrichtung
Es gilt $A B= B A$. Da $B$ diagonalisierbar ist, existiert eine Diagonalmatrix $D_B$, sodass gilt:
$ B=T D_B T^(-1) ==> B T=T D_B $
In den Übungen wurde besprochen, dass die Spaltenvektoren von $T$ Eigenvektoren von $B$ sind. Nun gilt es diese Eigenvektoren schlau auszuwählen!

Mit Teilaufgabe ii wissen wir, dass gilt:
$ Eig(A,lambda)= (Eig(B,mu_1) sect Eig(A,lambda)) plus.circle dots plus.circle(Eig(B,mu_l) sect Eig(A,lambda)) $
d.h. die Eigenvektoren von $A$ sind Linearkombinationen der Eigenvektoren von $B$. Wir wissen, dass die Eigenvektoren von $B$ zu unterschiedlichen Eigenwerten linear unabhängig sind. Also wählen wir für $i in 1,...,l$ jeweils $dim(Eig(B,mu_i) sect Eig(A,lambda))$ linear unabhängige Vektoren $v in Eig(B,mu_i) sect Eig(A,lambda) $ und nehmen ihre Vereinigung als Basisvektoren von $Eig(A,lambda)$. Dies wiederholen wir für alle weiteren $lambda in {lambda_1,...,lambda_k}$ und bilden die Vereinigung über all die so ausgewählten $v$.

Per Konstruktion sind diese $v$ alle Eigenvektoren von $A$ und Eigenvektoren von $B$. Wir konstruieren unser $T$, sodass die Spaltenvektoren von $T$ genau diese ausgewählten Eigenvektoren enthält und konstruieren $D_A$ und $D_B$ entsprechend, dass die Eigenvektoren mit ihren jeweiligen Eigenwerten skaliert werden. Es folgt:
$ A T= T D_A #h(1cm) B T= T D_B $ #endproof