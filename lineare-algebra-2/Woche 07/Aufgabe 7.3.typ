#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 7,
  problem-number: 3,
  doc
)


/* = Teilaufgabe i)
#text(fill: blue,[$lambda A=A' eq.not (A')^H=overline(lambda) A^H=overline(lambda) A$])

Aufgrund der Sesquilinearität gilt für alle $v_1,v_2,v_3,v_4 in K^n$ und $lambda_1,lambda_2,lambda_3,lambda_4 in K$:
$ s(lambda_1 v_1+ lambda_2 v_2, lambda_3 v_3+lambda_4 v_4) $
$ =lambda_1 s(v_1,lambda_3 v_3+lambda_4 v_4)+lambda_2 s(v_2,lambda_3 v_3+lambda_4 v_4) $
$ =lambda_1 overline(lambda)_3 s(v_1,v_3)+lambda_1 overline(lambda)_4 s(v_1,v_4)+lambda_2 overline(lambda)_3 s(v_2,v_3)+lambda_2 overline(lambda)_4 s(v_2,v_4) $

Angewendet auf das Problem:
$ s(lambda_1 v_1+ lambda_2 v_2, lambda_3 v_3+lambda_4 v_4) $
$ =(lambda_1 v_1+lambda_2 v_2)^T A (lambda_3 v_3+lambda_4 v_4) $
$ =(lambda_1 v_1)^T A (lambda_3v_3+lambda_4 v_4)+(lambda_2 v_2)^T A(lambda_3 v_3+lambda_4 v_4) $
$ =(lambda_1 v_1)^T A(lambda_3 v_3)+(lambda_1 v_1)^T A(lambda_4 v_4)+(lambda_2 v_2)^T A (lambda_3 v_3)+(lambda_2 v_2)^T A (lambda_4 v_4) $
$=lambda_1 lambda_3 v_1^T A v_3+$
#text(fill: red,[Hier muss ich noch drüber nachdenken])
$ =lambda_1 overline(lambda)_3 v_1^T A v_3+lambda_1 overline(lambda)_4 v_1^T A v_4+lambda_2 overline(lambda)_3 v_2^T A v_3+lambda_2 overline(lambda)_4 v_2^T A v_4 $
*/

= Teilaufgabe i)
Sei $ip(v,w)$ ein beliebiges Skalarprodukt. Wir werden später dieses Skalarprodukt auch mit der Notation $ip(v,w)_"Beliebig"$ versehen, um es vom Standardskalarprodukt $ip(v,w)_"Standard"$ zu unterscheiden. 

Bezeichne $E={e_1, dots, e_n}$ eine Basis vom $K^n$. 

Wir können $v$ und $w$ nun wie folgt darstellen:

$ v=sum_(i=0)^n lambda_i e_i=vec(lambda_1, dots.v, lambda_n) #h(1cm) w=sum_(j=0)^n mu_j e_j=vec(mu_1, dots.v, mu_n) $

Sei $A$ wie folgt definiert:
$ A:=mat(ip(e_1,e_1),dots,ip(e_n,e_1);dots.v,dots.down,dots.v;ip(e_1,e_n),dots,ip(e_n,e_n)) $
Dann gilt:
$ w^H A v= $ 
$
=(overline(mu_1),dots,overline(mu_n)) dot mat(ip(e_1,e_1),dots,ip(e_n,e_1);dots.v,dots.down,dots.v;ip(e_1,e_n),dots,ip(e_n,e_n)) dot vec(lambda_1,dots.v,lambda_n) $

$ =(overline(mu_1),dots,overline(mu_n)) dot  vec(sum_(i=1)^n ip(e_i,e_1)dot lambda_i,dots.v, sum_(i=1)^n ip(e_i,e_n)dot lambda_i ) $

$ =   sum_(j=1)^n overline(mu)_j dot sum_(i=1)^n ip(e_i,e_j) dot lambda_i $
$ = ip(sum_(i=1)^n lambda_i e_i,sum_(j=1)^n mu_j e_j) $
$ = ip(v,w) $

Somit gilt für dieses $A$ die zu zeigende Formel. $checkmark$

Die Matrix $A$ besitzt aufgrund der Wahl der Standardbasis nur reellwertige Einträge. Ferner ist das Skalarprodukt hermitisch, sodass für alle $i,j in {1,dots,n}$ gilt: $ip(e_i,e_j)=ip(e_j,e_i)$. Folglich gilt $A=A^T$ und $A$ ist damit hermitisch. $checkmark$

Betrachten wir nun einen potentiell existierenden Eigenwert $kappa$ (sorry, $lambda$ ist schon belegt) mit einem dazugehörigen Eigenvektor $0 eq.not u in KK^n$. 

Existiert nun ein Eigenwert $kappa$ zum Eigenvektor $u$, für den gilt $A u=kappa u$, so folgt:
$ ip(u,u)_"Beliebig"=u^H A u=u^H kappa u= kappa ip(u,u)_("Standard") ==> kappa=(ip(u,u)_"Beliebig")/(ip(u,u)_"Standard") $
Aus dem wunderschönen Umstand, dass $ip(u,u) in RR^+$ unabhängig vom gewählten Skalarprodukt gilt, folgt, dass $kappa$ reellwertig und größer als Null sein muss. Da dies unabhängig von der Wahl des Eigenvektors $u$ gilt, sind alle Eigenwerte positiv und reell.  $checkmark$ 

Somit erfüllt das angegebene $A$ alle Bedingungen.
#endproof


= Teilaufgabe ii)
Wir beweisen Hin- und Rückrichtung seperat:

== Hinrichtung
Sei $beta$ nicht ausgeartet. 
Dann gilt (nicht ausgeartet in der zweiten Komponente):
$ forall v in K^n: f(A v)=0 ==> f "ist die Nullabbildung" $
Hieraus folgt insbesondere, dass $A eq.not 0$ gilt, da sonst $beta$ in der zweiten Komponente ausgeartet wäre.


Ferner gilt (nicht ausgeartet in der ersten Komponente):
$ forall f in (K^n)^*: f(A v)=0 ==> v=0 $

Um zu vermeiden, dass die Nicht-Ausgeartetheit in der ersten Komponente verletzt wird, muss für jedes $0 eq.not v in K^n$ ein $f in (K^n)^*$ existierten, für welches $A v in.not ker(f)$ gilt.  

Hierzu betrachten wir folgende Zwischenüberlegung:

#zwischproof[
Der Schnitt der Kerne aller linearen Abbildungen $f in L(RR^n,K)$ ist gleich dem Nullvektor.

#italic("Beweis"): Wir betrachten die folgenden $n+1$ linearen Abbildungen der Form:
$ f_0 (v)=sum_(i=1)^n v_i=v_1+v_2+dots+v_n $
$ f_j (v)=sum_(i=1)^n (1-2 delta_(i j)) v_i=v_1+dots+v_(j-1)-v_j+v_(j+1)+dots+v_n #h(5mm) j=1,dots,n $

Diese Funktionen sind linear, da gilt:
$ f_0(lambda v+mu tilde(v))=sum_(i=1)^n (lambda v_i+mu tilde(v)_i)=lambda sum_(i=1)^n v_i+mu sum_(i=1)^n tilde(v)_i=lambda f_0(v)+lambda f_0(tilde(v)) checkmark $
$ f_j (lambda v+mu tilde(v))=sum_(i=1)^n (1-2 delta_(i j)) (lambda v+mu tilde(v))=lambda sum_(i=1)^n (1-2 delta_(i j)) v+mu sum_(i=0)^n (1-2 delta_(i j)) tilde(v)=lambda f_j (v)+mu f_j (tilde(v)) checkmark $

Betrachtet man nun den Schnitt der Kerne dieser linearen Abbildungen, so erkennt man, dass ein $v in RR^n$ nur in diesem Schnitt liegen kann, wenn für alle $j in {0, dots, n} f_j(v)=0$ gilt. Insbesondere gilt dann auch für alle $j in {1,dots,n}: f_(j-1) (v)=f_j$. 

Wendet man diese Erkenntnis für $f_0$ und $f_1$ an, so erhält man:
$ f_0 (v)=f_1(v) <==> sum_(i=1)^n v_i=sum_(i=1)^n (1-2 delta_(i 1)) v_i <==> v_1=-v_1 <==> v_1=0  $
Somit muss ein Element im Schnitt der Kerne als ersten Eintrag die Null haben. 

Wendet man nun dieses Konzept für $f_1$ und $f_2$ an, so erhält man:
$ f_1 (v)=f_2(v) <==> sum_(i=1)^n (1-2 delta_(i 1)) v_i=sum_(i=1)^n (1-2 delta_(i 2)) v_i <==> -v_1+v_2=v_1-v_2 $
Da wir wissen, dass $v_1$ gleich Null sein muss, wenn $v$ im Schnitt der Kerne der linearen Abbildungen ist, folgt, dass $v_2$ gleich Null gilt. 

Wendet man dieses Konzept nun induktiv n-Mal an, so erhält man, dass gilt:
$ v_1=v_2=dots=v_(n-1)=v_n=0 $
Somit haben wir gezeigt, dass kein weiterer Vektor $v in RR^n$ existieren kann, der im Schnitt aller linearen Abbildungen $f in L(RR^n,K)$ liegen kann. 

Es folgt unmittelbar aus der Definition einer linearen Abbildung, dass die Null immer in ihrem Kern liegt. 

Hieraus folgt die zu zeigende Aussage. #endproof
]

Hat die Matrix $A$ Vollrang, so ist die lineare Abbildung, deren Darstellungsmatrix $A$ ist, injektiv. Dann gilt $dim(ker(A))=0$, d.h. $A v=0 <==> v=0$. 

Hat $A$ nicht Vollrang, so gilt dies nicht und $A$ bildet Elemente aus $v$ ungleich dem Nullvektor auf den Nullvektor ab,  was jedoch dazu führt, dass $beta$ in der ersten Komponente ausgeartet ist. 

Aus der Zwischenüberlegung folgt nun, dass $beta$ nicht in der ersten Komponente ausgeartet ist, wenn $A$ Vollrang hat, da in diesem Fall $f(A v)=0 forall f in (K^n)^*$ folgt, dass $v=0$ gelten muss. Da $A$ Vollrang hat, ist $A$ invertierbar, d.h. Element der General Linear Group. $checkmark$


== Rückrichtung
Sei zum Beweis der Rückrichtung $A in G L_n (K)$ beliebig, aber fest.

Wir untersuchen auf Ausgeartetheit in der ersten Komponente. Da $n >= 1$ gilt, existiert mindestens ein $f in (K^n)^*$, für welches ein $v in K^n$ existiert, sodass $f(v) eq.not 0$ gilt. Es folgt, dass gilt:
$ forall f in (K^n)^*: f(A v)=0 ==>A f(v)=0 ==> A=0 "oder" v=0 $
Die Nullmatrix ist nicht invertierbar, also folgt, dass $v=0$ gilt, also dass $beta$ nicht ausgeartet in der ersten Komponente ist. 


Wir untersuchen auf Ausgeartetheit in der zweiten Komponente: 
$ forall v in K^n: f(A v)=0 ==> A f(v)=0 ==> A=0 "oder" f=0 $
Die Nullmatrix ist nicht invertierbar, also folgt, dass $f=0$ gilt, also dass $beta$ nicht ausgeartet in der zweiten Komponente ist. 

Folglich ist $beta$ nicht ausgeartet, wenn $A in G L_n (K)$ gilt. #endproof 

/* Die ist ja netterweise gestorben

= Teilaufgabe iii)
Nach Teilaufgabe i gibt es für ein beliebiges $v in K^n$ eine hermitische Matrix $A$, für die gilt:
$ <v,w_f> =v^T A w_f $
Hieraus folgt, dass wir für gegebenes $v_T$ ein $w_f$ und die passende hermitische Matrix $A$ finden müssen, sodass gilt:
$ v^T A w_f=f $
#text(fill:red,[Auch nicht fertig])

*/