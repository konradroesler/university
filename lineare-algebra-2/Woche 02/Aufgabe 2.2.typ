#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 2,
  problem-number: 2,
  doc
)

= Berechnung des charakteristischen Polynoms
Wir bringen $A-lambda I_4$ durch verschiedene Elementarumformungen in obere Dreiecksgestalt, um so das charakteristische Polynom von A ablesen zu können.

$ det(A-lambda I_4)=det mat(-lambda,-3,3,0;-3,-lambda,3,0;-1,-1,2-lambda,2;-2,-2,4,1-lambda) $

Wir tauschen zu Anfang die erste Zeile mit der dritten Zeile und daraufhin die vierte Spalte mit der ersten Spalte, um die Matrix $A'$ zu erhalten.
$ det(A -lambda I_4)=(-1)^2 det mat(2,-1,2-lambda,-1;0,-lambda,3,-3;0,-3,3,-lambda;1-lambda,-2,4,-2) $
Wir addieren jetzt ein $(lambda-1)/2$-faches der ersten Zeile zur letzten Zeile und erhalten so die Matrix $A''$:
$ det(A -lambda I_4)=det mat(2,-1,2-lambda,-1;0,-lambda,3,-3;0,-3,3,-lambda;0,(-lambda-3)/2,(-lambda^2+3lambda+6)/2,(-lambda-3)/2) $
Nun vertauschen wir die dritte und vierte Spalte. Hiernach vertauschen wir die zweite und dritte Zeile und multiplizieren letztendlich das Skalar $-2$ mit der letzten Zeile. Hieraus erhalten wir die Matrix $A'''$:

$ det(A -lambda I_4)= -1/2 dot det mat(2,-1,-1,2-lambda;0,-3,-lambda,3;0,-lambda,-3,3;0,lambda+3,lambda+3,lambda^2-3lambda-6) $

Nun addieren wir ein $-lambda/3$-faches der zweiten Zeile zur dritten Zeile und ein $(lambda+3)/3$-faches der zweiten Zeile zur vierten Zeile und erhalten so die Matrix $A''''$:

$  det(A -lambda I_4)= -1/2 dot det  mat(2,-1,-1,2-lambda;0,-3,-lambda,3;0,0,-3+lambda^2/3,3-lambda;0,0,lambda+3-(lambda^2-3lambda)/3,lambda^2-2lambda-3)=-1/2 dot det 
mat(2,-1,-1,2-lambda;0,-3,-lambda,3;0,0,(lambda^2-9)/3,3-lambda;0,0,(-lambda^2+9)/3,(lambda-3)dot (lambda+1)) $

An dieser Stelle vertauschen wir die dritte und vierte Spalte (welches eine Änderung des Vorzeichens der Determinante nach sich zieht) und addieren wir ein $(lambda+1)$-faches der dritten Zeile zur vierten Zeile und erhalten die Matrix $A'''''$:

$ det(A -lambda I_4)= 1/2 dot det  mat(2,-1,2-lambda,-1;0,-3,3,-lambda;0,0,3-lambda,(lambda^2-9)/3;0,0,0,(-lambda^2+9)/3+(lambda^3+lambda^2-9lambda-9)/(3))= 1/2 dot det mat(2,-1,2-lambda,-1;0,-3,3,-lambda;0,0,3-lambda,(lambda^2-9)/3;0,0,0,(lambda^3-9lambda)/3) $

Nun berechnen wir die Determinante, die das charakteristische Polynom definiert:
$ det(A -lambda I_4)=1/2 dot 2 dot (-3) dot (3-lambda) dot (lambda^3-9lambda)/3=lambda^4-3lambda^3-9lambda^2+27lambda =:P_A (lambda) $


= Berechnung der Eigenwerte
Die Eigenwerte sind die Nullstellen des charakteristischen Polynoms. Hieraus folgt: 

$ lambda^4-3lambda^3-9lambda^2+27lambda =(lambda-3)^2 dot lambda dot (lambda+3) $
Daher sind -3, 0 und 3 die einzigen Eigenwerte von $A$.

= Berechnung der Eigenvektoren und Eigenräume

== Berechnung der Eigenvektoren und des Eigenraums zum Eigenwert $lambda=0$

=== Berechnung der Eigenvektoren
Wir suchen alle $v=vec(v_1,v_2,v_3,v_4) in RR^4$, für die gilt:
$ mat(0,-3,3,0;-3,0,3,0;-1,-1,2,2;-2,-2,4,1) dot vec(v_1,v_2,v_3,v_4)=vec(-3v_2+3v_3,-3v_1+3v_3,-v_1-v_2+2_v_3+2v_4,-2v_1-2v_2+4v_3+v_4)=vec(0,0,0,0) $
Aus der ersten Zeile folgt $v_2=v_3$. Aus der zweiten Zeile folgt $v_1=v_3$. Aus der dritten Zeile folgt $v_4=0$. Aus der vierten Zeile folgen keine neuen Informationen, da diese von den anderen Zeilen linear abhängig ist. Hieraus folgt, dass die Eigenvektoren zum Eigenwert $0$ in der folgenden Menge liegen:

$ v_(lambda_0)={vec(k,k,k,0) |k in RR without{0} } $

=== Angabe des Eigenraums Eig(A,0)
Es gilt:
$ Eig(A,0)={vec(k,k,k,0) |k in RR } $ #endproof

== Berechnung der Eigenvektoren und des Eigenraums zum Eigenwert $lambda=3$

Wir suchen alle $v=vec(v_1,v_2,v_3,v_4) in RR^4$, für die gilt:
$ mat(-3,-3,3,0;-3,-3,3,0;-1,-1,-1,2;-2,-2,4,-2) dot vec(v_1,v_2,v_3,v_4)=vec(0,0,0,0) $

Wir stellen ein lineares Gleichungssystem auf, welches wir durch Elementarumformungen lösen:

$ mat(-3,-3,3,0,|0;-3,-3,3,0,|0;-1,-1,-1,2,|0;-2,-2,4,-2,|0) => mat(1,1,-1,0,|0;1,1,-1,0,|0;-1,-1,-1,2,|0;-1,-1,2,-1,|0)  => mat(1,1,-1,0,|0;0,0,0,0,|0;0,0,-2,2,|0;0,0,1,-1,|0)  $ 

Wir sehen in den unteren beiden Zeilen, dass $v_3=v_4$ gelten muss. Ferner sehen wir in der ersten Zeile, dass $v_1+v_2= v_3$ gelten muss. Folglich sind die Eigenvektoren zum Eigenwert $lambda=3$ in folgender Menge zu finden:

$ v_(lambda_3)={mu dot vec(1,0,1,1)+nu dot vec(0,1,1,1) |mu,nu in RR and not (mu=nu=0) } $

=== Angabe des Eigenraums Eig(A,3)
Es gilt:
$ Eig(A,3)={mu dot vec(1,0,1,1)+nu dot vec(0,1,1,1) |mu,nu in RR } $ #endproof


== Berechnung des Eigenraums zum Eigenwert $lambda=-3$


Wir suchen alle $v=vec(v_1,v_2,v_3,v_4) in RR^4$, für die gilt:
$ mat(3,-3,3,0;-3,3,3,0;-1,-1,5,2;-2,-2,4,4) dot vec(v_1,v_2,v_3,v_4)=vec(0,0,0,0) $

Wir stellen ein lineares Gleichungssystem auf, welches wir durch Elementarumformungen lösen:
$ mat(3,-3,3,0,|0;-3,3,3,0,|0;-1,-1,5,2,|0;-2,-2,4,4,|0) => mat(1,-1,1,0,|0;-1,1,1,0,|0;-1,-1,5,2,|0;-1,-1,2,2,|0) => mat(1,-1,1,0,|0;0,0,2,0,|0;0,-2,6,2,|0;0,-2,3,2,|0) => mat(1,-1,1,0,|0;0,0,2,0,|0;0,-2,6,2,|0;0,0,-3,0,|0) $
Aus der zweiten und vierten Zeile folgt jeweils $v_3=0$. Somit folgt aus der dritten Zeile $v_2=v_4$. Aus der ersten Zeile folgt somit auch $v_1=v_2$. Insgesamt folgt so $v_1=v_2=v_4$ und die Eigenvektoren zum Eigenwert $lambda=-3$ liegen in der folgenden Menge:

$ v_(lambda_(-3))={mu dot vec(1,1,0,1)|mu in RR without {0}} $

=== Angabe des Eigenraums Eig(A,-3)
Es gilt:
$ Eig(A,-3)={mu dot vec(1,1,0,1)|mu in RR } $ #endproof


