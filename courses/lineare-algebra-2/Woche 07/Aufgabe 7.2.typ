#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 7,
  problem-number: 2,
  doc
)

= Teilaufgabe i)
#text(fill: red,[Doch nicht so ganz richtig; besser wären Binomialkoeffizienten...])

Wir beweisen per vollständiger Induktion, dass für alle $k >=d+1$ gilt:
$ J_d (lambda) ^k=mat(lambda^k, d dot lambda^(k-1), dots, d dot lambda^(k-d+1);0,lambda^k,dots,d dot lambda^(k-d+2);dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda^k) $
Für $0<k<d+1$ ersetze man alle $lambda^i$ mit $i<0$ mit dem Wert $0$. Ferner gelte im Rahmen dieses Beweises $0^0:=1$.

Nun zum Beweis dieser Aussage:

== Induktionsanfang:
$k=1$: $ J_d (lambda)=mat(lambda, d dot lambda^0, dots, 0;0,lambda,dots,0;dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda) $
Dies entspricht genau der postulierten Form für den Jordan-Block der Größe $k=1$, da gilt: $d dot lambda^0=1 dot 1=1$ $checkmark$

== Induktionsvoraussetzung:
Es gilt:
$ J_d (lambda) ^k=mat(lambda^k, d dot lambda^(k-1), dots, d dot lambda^(k-d+1);0,lambda^k,dots,d dot lambda^(k-d+2);dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda^k) $
Hierbei ist zu beachten, dass wie bereits erläutert, $lambda^i$ mit $i<0$ in dieser Notation mit dem Wert $0$ ersetzt werden. 

== Induktionsschritt:
Es gilt:
$ J_(d)(lambda)^(k+1)=J_d (lambda)^k dot J_d(lambda)=mat(lambda^k, d dot lambda^(k-1), dots, d dot lambda^(k-d+1);0,lambda^k,dots,d dot lambda^(k-d+2);dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda^k) dot mat(lambda, lambda^0, dots, 0;0,lambda,dots,0;dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda) $
$ =mat(lambda^(k+1),(d+1) dot lambda^k, dots, (d+1) dot lambda^(k-d+2);0,lambda^(k+1), dots, (d+1) dot lambda^(k-d+3);dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda^(k+1)) $
Die Matrix $J_(d)(lambda)^(k+1)$ hat genau die postulierte Form, weshalb wir den Induktionsschritt an dieser Stelle erfolgreich abschließen können. #endproof

= Teilaufgabe ii)
Nach Korollar 2.34 besitzt jeder Endomorphismus im $CC$-Vektorraum eine Jordan-Normalform. 

== Nebenbetrachtung: Kein Jordan-Block zum Eigenwert 0
Wir beweisen nun, dass kein Jordan-Block zum Eigenwert Null existieren kann. Beweis per Widerspruch! Angenommen, so ein Jordan-Block existiere und es gilt darüber hinaus $f^k=f$. Dann hat jedoch dieser Jordan-Block die folgende Form
$ mat(0,1,0,dots,0;0,0,1,dots,0;dots.v,dots.v,dots.v,dots.down,dots.v,;0,0,0,dots,1;0,0,0,dots,0) $
Auf Blatt 11, Aufgabe 1 aus der Linearen Algebra und Analytischen Geometrie bei Prof. Walther im Wintersemester 2023/24 hatten wir gesehen, dass solche Matrizen nilpotent sind. Wir haben ferner gezeigt, dass sich die Diagonale mit den Einsen mit jeder weiteren Anwendung von $f$ jeweils eine Diagonale näher an die obere rechte Ecke der Matrix heranbewegt, ehe sie der Nilpotenz der Matrix zum Opfer fällt. Dies ist ein Widerspruch zur Annahme, dass ein $k in NN$ existiert, sodass $f^k=f$ gilt.

Folglich müssen wir uns in dieser Aufgabe mit keinem Jordan-Block zu einem Eigenwert 0 herumschlagen. $checkmark$

== Betrachten wir einen Jordan-Block...

Wir betrachten nun einen Jordanblock beliebigen Jordan-BLock

Da $f^k=f$ gilt, gilt muss für jeden einzelnen Jordan-Block gelten:
$J_d (lambda)=J_d (lambda)^k$, d.h.:
$ mat(lambda, 1, dots, 0;0,lambda,dots,0;dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda)=mat(lambda^k, d dot lambda^(k-1), dots, d dot lambda^(k-d+1);0,lambda^k,dots,d dot lambda^(k-d+2);dots.v,dots.v,dots.down,dots.v;0,0,dots,lambda^k) $
Damit die Gleichheit gilt, müssen die Einträge an gleicher Stelle in der rechten und linken Matrix paarweise gleich sein. Aus dem Eintrag $(a_(1 1))$ folgt:
$ lambda^k=lambda overbrace(==>,lambda eq.not 0) lambda^(k-1)=1 $
Somit folgt mit dem Eintrag $(a_(1 2))$ (in der ersten Zeile und zweiten Spalte):
$ d dot lambda^(k-1)=1 ==> d=1 $
Somit folgt, dass alle Jordan-Blöcke die Größe 1 haben. 

Somit existiert mit der Jordan-Normalform eine Darstellungsmatrix von $f$, die in Diagonalgestalt ist. Somit ist $f$ per Definition 2.1 diagonalisierbar. #endproof


