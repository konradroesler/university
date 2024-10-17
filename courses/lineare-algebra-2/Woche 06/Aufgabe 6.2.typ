#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 6,
  problem-number: 2,
  doc
)

== Weltanschauliche Festlegungen

Man kann $a(dot,w): U -> K$ als Element von $U^*$ auffassen, da diese eine lineare Abbildung ist. Ferner kann man die Menge $a(dot,dot)$ als Teilmenge von $U^*$ (d.h. Summe von Elementen in $U^*$, summiert über alle Elemente von $W$) auffassen. Wir nennen diese Menge $X$.  

== Beweis der Gleichheit der Dimensionen

Es gilt: $dim(X)=dim(W)$. Sei zum Beweis ${w_1,dots,w_n}$ eine n-dimensionale Basis von $W$. Nun betrachten wir die Menge ${a(dot,w_1),dots, a(dot,w_n)}$. Diese ist linear unabhängig, da für $lambda_1, dots lambda_n in K$ (für $W$ als K-Vektorraum) gilt:
$ sum_(i=0)^n lambda_i a(dot,w_i)=0 overbrace(==>, "Linearität") a(dot, sum_(i=0)^n lambda_i w_i)=0 overbrace(==>, "nicht ausgeartet") sum_(i=0)^n lambda_i w_i=0 overbrace(==>,w_i "Basis") lambda_1= dots = lambda_n=0 $
Ferner ist diese Menge auch ein Erzeugendensystem, da für alle $w in W$ gilt:
$ w=sum_(j=0)^n mu_j w_j ==> a(dot, w)=a(dot, sum_(j=0)^n mu_j w_j)=sum_(j=0)^n mu_j a(dot,w_j) $
Somit ist ${a(dot,w_1),dots, a(dot,w_n)}$ eine n-dimensionale Basis von $X$. Da auch $W$ eine n-dimensionale Basis hat, folgt direkt, dass gilt:
$ dim(W)=dim(X) #h(1cm) checkmark $

== Anwendung eines hilfreichen Lemmas aus dem Skript

Nach Lemma 2.14 gilt, da $U$ und $W$ endlichdimensional sind und somit auch $X$ endlichdimensional sein muss:
$ dim(U)=dim(X^0)+dim(X) $

== Betrachtung des Annihilators

Wir betracheten nun die Menge $X^0$ in der Absicht, ihre Dimension zu bestimmen. Es gilt per erster Definition vom Annihilator von $X$:
$ X^0={a(dot,w) in U^*| a(u,w)=0 " für alle " u in U} $
Da die Bilinearform nicht ausgeartet in der zweiten Variable ist, folgt direkt aus der Definition der Bilinearform, dass gilt: 
$ X^0={a(dot,0)} ==> dim(X^0)=0 $

== Folgerungen

Da $dim(X^0)=0$ gilt, folgt $dim(U)=dim(X)$. Wie im ersten Absatz diskutiert, gilt jedoch auch $dim(X)=dim(W)$. Daraus folgt die Aussage:
$ dim(U)=dim(W) $ #endproof