#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 10,
  problem-number: 3,
  doc
)

//$
//N subset.neq A(V) and dim(N) = dim(A(V)) -1 \ <==> \ (forall M subset.eq A(V) and M sect N = emptyset ==> (M = N or M subset N or N subset M)
//$

Sei $U_1$ der zu $M$ gehörende Untervektorraum und $U_2$ der zu $N$ gehörende Untervektorraum. 
= #emoji.arrow.r

Es gilt $N subset.neq A(V)$ und es gelte:
$ dim(N)+1 =dim(U_2)+1= dim(A(V))=dim(V) $
Sei $M subset.eq A(V)$ beliebig, sodass $M sect N = emptyset$ erfüllt wird.

Da $M subset.eq A(V)$ und $N subset.neq A(V)$ gilt, gilt $M union N subset.eq A(V)$. Es folgt direkt, dass gilt: 
$  dim(angle.l N union M angle.r_"aff") <= dim(V) $

Mit Satz 4.24 a) aus der Vorlesung wissen wir, dass gilt:
$ dim(angle.l N union M angle.r_"aff")=dim(U_1+U_2)+1 $
Wenden wir ferner den Dimensionssatz für Unterräume an, so erhalten wir:
$ dim(U_1+U_2)+1=dim(U_1)+dim(U_2)-dim(U_1 sect U_2)+1 $
Da $dim(U_2)+1 =dim(V) $ gilt (siehe oben), folgt, dass gilt:
$ dim(U_1+U_2)+1=dim(V)+dim(U_1)-dim(U_1 sect U_2) $
Insgesamt folgt aus dieser Liste an (Un-)Gleichungen, dass gilt:
$ dim(V)+dim(U_1)-dim(U_1 sect U_2)<=dim(V) $
Umstellen ergibt:
$ dim(U_1)<=dim(U_1 sect U_2) $
Mit Lemma 3.31 aus der LinA $I^*$ bei Frau Walther folgt:
$ dim(U_1)=dim(U_1 sect U_2) $
Mit Lemma 3.33 aus der LinA $I^*$ bei Frau Walther folgt:
$ U_1 subset.eq U_2 $
Somit gilt gemäß unserer Definition, dass jedes $M$ (schwach) parallel zu $N$ liegt. $checkmark$

= #emoji.arrow.l

Es gilt aufgrund der (schwachen) Parallelität $U_2 subset.eq U_1$. Folglich gilt:
$ dim(U_1 sect U_2)=dim(U_1)=dim(M) $
Mit Satz 4.24 a) aus der Vorlesung und dem Dimensionssatz für Unterräume folgt, analog zur Hinrichtung, dass für alle $M subset.eq A(V)$, die $N$ nicht schneiden, gilt:
$ dim(angle.l N union M angle.r_"aff")=dim(U_1+U_2)+1=dim(N)+dim(M)-dim(U_1 sect U_2)+1=dim(N)+1 $

Zur weiteren Argumentation dieser Richtung ist folgende Zwischenüberlegung von Nutzen:
#zwischproof[Wir wollen folgende zwei Behauptungen beweisen:

//#bold("Behauptung 1"): Sei $M$ ein affiner Unterraum. Sei $P_2$ ein beliebiger Punkt in $N$. Gilt nun auch $P_2 in.not M$, so haben die affinen Unterräume $M$ und $N$ keine Schnittpunkte. 

#bold("Behauptung"): Sei $M$ ein affiner Unterraum mit $U_1 subset.eq U_2$. Ist $M sect N eq.not emptyset$, so gilt $N subset.eq M$.

/*#italic("Beweis Behauptung 1"): Angenommen, es gäbe einen Schnittpunkt, so würde ein $P_1 in M sect N$ existieren, sodass gilt:
$ P_1+u_1=P_2+u_2 #h(5mm) u_1 in U_1, u_2 in U_2 $
Mit $U_2 in U_1$ folgt, dass $u_1+(-u_2) in U_1$ gilt, sodass gelten müsste:
$ P_1+(u_1+(-u_2))=P_2 $
Dies bedeutet insbesondere, dass $P_2 in M$ gelten müsste, was der Konstruktion widerspricht. $arrow.zigzag$
*/

#italic("Beweis"): Gemäß Voraussetzung existiert ein $P_0 in M sect N$. Wir wählen dieses $P_0$ als Aufpunkt von $M$ und als Aufpunkt von $N$. Dann gilt für ein beliebiges $P_n in N$, dass ein $u_n in U_2$ existiert, sodass gilt: $P_n=P_0+u_n$. Es folgt, da $u_n in U_1$ liegen muss, und der Stützvektor gleich ist, dass $P_n in M$ gilt. Da unsere Wahl von $P_n$ beliebig ist, folgt, dass gilt: $N subset.eq M$. $checkmark$

]

Nach Satz 4.18 kann man mit der Zwischenüberlegung zwei affine Unterräume $A(W_1)$ und $A(W_2)$ finden, die Hyperebenen von $A(V)$ sind und sich nicht schneiden. 

Wähle nun die Hyperebene von $A(V)$, die auf den Namen $A(W_1)$ hört, so, dass $N subset.eq A(W_1)$ gilt. Wähle $M$ so, dass $M$ eine Hyperebene von $A(V)$ ist und sich nicht mit $A(W_1)$ schneidet. Es gilt nun $dim(M)=dim(V)-1$

Es folgt, dass gilt: $dim(angle.l N union M angle.r_"aff")=dim(V)$. Somit folgt dann:
$ dim(V)=dim(N)+1 $
D.h. $N$ ist eine Hyperebene von $A(V)$. #endproof
