#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 1,
  problem-number: 1,
  doc
)

= Teilaufgabe i

Wir beweisen erst die Hilfsaussage $F^n (v)=lambda^n v$ und folgern hieraus, dass $lambda=0$ gelten muss.

== Beweis der Hilfsaussage
Wir führen einen Beweis per vollständiger Induktion über $n$ durch, um zu zeigen, dass für einen zum Vektor $v$ gehörenden Eigenwert $lambda$ gilt:
$ F^n (v)=lambda^n v $

=== Induktionsanfang
Sei $n=1$. Es gilt: 
$ F^1 (v) = lambda v $

=== Induktionsschritt
Sei die Formel für $n-1$ bewiesen, d.h. es gilt $F^(n-1) (v)=lambda^(n-1) v$. 

Betrachten wir nun also $F^n (v)$:
$ F^n (v)=F^(n-1) (F(v))=F^(n-1) (lambda v)=lambda F^(n-1) (v) = lambda^(n) v $

== Folgerung aus der Hilfsaussage
Per Aufgabenstellung gilt $F^n (v)=0$, wobei $v$ als Eigenvektor ungleich Null ist. Hieraus folgt, dass gilt: $ lambda^n v=0 ==> lambda^n=0 $
Per Satz vom Nullprodukt folgt $lambda=0$. 

#endproof

= Teilaufgabe ii
Aus der Hilfsaussage (Abschnitt 1.1) folgt $ F^2 (v)=lambda^2 v=lambda v=F(v) ==> lambda^2=lambda ==> lambda in {0,1}  $

#endproof

= Teilaufgabe iii
== Gegenbeispiel zu i

Wir wählen für unser Gegenbeispiel die Drehmatrix für eine dreidimensionale Drehung um die $x_1$-Achse mit Matrizeneinträgen in $RR$.

Diese Drehung hat als einzigen Eigenwert 0. Den Beweis führen wir mit dem charakteristischen Polynom:
$ det(A-lambda I_n)=det mat(-lambda, 0, 0; 0,-lambda,1;0,-1,-lambda) = -det mat(-lambda, 0, 0; 0, -1, -lambda; 0, -lambda, 1)= -det mat(-lambda,0,0; 0,-1,-lambda;0,0,lambda^2+1) $
$ =(-1) dot (-lambda) dot (-1) dot (lambda^2+1)=lambda^3+lambda $
Hieraus folgt mit dem charakteristischen Polynom und der Wahl des Körpers $RR$, dass $lambda=0$ der einzige Eigenwert der Drehmatrix ist. 

Wir beweisen, dass die Drehmatrix nicht nilpotent ist, denn es gilt:
$ mat(0,0,0;0,0,1;0,-1,0)^5 = mat(0,0,0;0,0,1;0,-1,0)^3 dot mat(0,0,0;0,-1,0;0,0,-1) = mat(0,0,0;0,0,1;0,-1,0)^2 dot mat(0,0,0;0,0,-1;0,1,0) $  $ = mat(0,0,0;0,0,1;0,-1,0)^1 dot mat(0,0,0;0,1,0;0,0,1) = mat(0,0,0;0,0,1;0,-1,0) $
Hieraus folgt für alle $n in NN$:
$ mat(0,0,0;0,0,1;0,-1,0)^n=mat(0,0,0;0,0,1;0,-1,0)^(n+5) $
Somit kann die vorliegende Matrix niemals nilpotent werden und ist daher ein zulässiges Gegenbeispiel. #endproof

== Gegenbeispiel zu ii
Sei $A=mat( 1, 34, 0; 0, 0, 23; 0, 0, 0)$. Es gilt, wie man leicht nachrechnen kann: $A^2=mat(1,34,782;0,0,0;0,0,0)$. Ferner gilt:
$ det(A-lambda I_n) = det(mat(1-lambda,34,0;0,-lambda,23;0,0,-lambda)) =(1-lambda)(-lambda)(-lambda) $
Nach dem charakteristischen Polynom folgt, dass die Eigenvektoren von $A$ in ${0,1}$ sind. Jedoch gilt $A eq.not A^2$. Somit gilt die Rückrichtung von ii i.A. nicht. #endproof



= Teilaufgabe iv
Da $F$ ein Automorphismus ist, ist $F$ bijektiv. Es folgt, dass $F$ injektiv ist, weshalb $dim(ker(F))=0$ gilt. Hieraus folgt $F(v)=0 <==> v=0$. Unter Anwendung der Definition von Eigenwerten folgt $0=F(v)=lambda v <==> v=0$. Hieraus folgt, dass $lambda=0$ kein Eigenwert von $F$ ist, da $v=0$ kein zulässiger Eigenvektor ist. 

Es gilt (für $lambda eq.not 0$):
$ v=F^(-1) (F(v))=F^(-1) (lambda v)=lambda F^(-1) (v) ==> F^(-1) (v)= v/lambda= lambda^(-1) v $
Folglich ist $lambda^(-1) eq.not 0$ ein Eigenwert von $F^(-1)$ vom Eigenvektor $v$. #endproof 

= Teilaufgabe v
Da für alle Vektoren $v$ gilt, dass $lambda=0$ kein passender Eigenwert ist, folgt: 
$ f(v)=lambda v=0 <==> v=0 $
Folglich gilt $dim(ker(F)=0)$, d.h. F ist injektiv. Da F endlich erzeugt ist, findet der Dimensionssatz (Satz 4.16 aus LinA I\*) Anwendung und es folgt direkt, dass F surjektiv und damit auch bijektiv, d.h. ein Automorphismus ist.  #endproof