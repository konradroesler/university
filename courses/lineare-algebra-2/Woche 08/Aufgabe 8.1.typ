#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra  II\*],
  sheet-number: 8,
  problem-number: 1,
  doc
)

= Teilaufgabe i)

Wir prüfen die Untervektorraumraumaxiome und prüfen daraufhin auf Summen und direkte Summen-Eigenschaften.

== Prüfung der Untervektorraumaxiome

$0_V in W^bot$, da für alle $w in W$ gilt: $ip(0_V,w)=ip(0_K dot 0_V,w)=0_K dot ip(0_V,w)=0$. Somit ist $W^bot$ nicht leer. 

Sei nun $v_1$ und $v_2$ zwei beliebige Elemente aus $W^bot$, für die gilt:
$ ip(v_1,w)=ip(v_2,w)=0 #h(5mm) forall w in W $

Dann gilt: $ ip(v_1+v_2,w)=ip(v_1,w)+ip(v_2,w)=0 #h(5mm) forall w in W $

Sei nun $lambda in K$ und $v in W^bot$, d.h. es gilt $ip(v,w)=0 #h(2mm) forall w in W$. Dann gilt:
$ ip(lambda v,w)=lambda ip(v,w)=0 $
Somit haben wir gezeigt, dass $W^bot$ ein Untervektorraum von $V$ ist. $checkmark$

== Prüfung der Summe
Sei $v in V$. Falls $v in W$ gilt, gilt auch $v in W+W^bot$. Nehmen wir daher nun an, dass $v in.not W$ gilt. 

Nehmen wir uns nun eine Orthonormalbasis $B={w_1,dots,w_k}$ von $W$. Man ergänze $B$ (beispielsweise mit dem Gram-Schmidt-Verfahren) mit geeigneten Vektoren aus $v$ zu einer Orthonormalbasis $E:={w_1,dots,w_k,w_(k+1),dots,w_n}$ von V. Da $V$ per Aufgabenstellung endlichdimensional ist, ist auch $W$ endlichdimensional. Aus dem Umstand, dass $W$ ein Unterraum ist und wir $v in.not W$ annehmen, folgt, dass gilt:
$ v=sum_(i=k+1)^n lambda_i w_i $

Folglich gilt für ein beliebiges $w:=sum_(j=1)^k mu_i w_i$:

$ ip(v,w)=sum_(i=k+1)^n sum_(j=1)^k lambda_i overline(mu_j) dot ip(w_i,w_j) $

Da wir eine Orthonormalbasis vorliegen haben, folgt, dass $ip(v,w)=0$ gilt. Somit gilt $v in W^bot$, wenn $v in.not W$ gilt. Somit folgt:
$V=W+W^bot$. $checkmark$


== Prüfung der direkten Summe
Sei $w in W sect W_0$. Dann gilt per Defition von $W_0$, da $w in W_0$ und $w in W$ gilt:
$ ip(w,w)=0 overbrace(==>,"positive Definitheit des Skalarproduktes") w=0  $
Somit liegt nur der Nullvektor im Schnitt von $W$ und $W^bot$, d.h. die Summe ist direkt. $checkmark$ #endproof


= Teilaufgabe ii)

Per Definition vom Annihilator gilt:
$ W^0={f in V^* | f(w)=0 "für alle" w in W} $

Nach Lemma 2.14 gilt:
$ dim(V)=dim(W)+dim(W_0) $

Nach Satz 3.40 aus der Linearen Algebra und Analytischen Geometrie $I^*$ bei Prof. Walther im Wintersemester 2023/24 gilt:
$ dim(W sect W^bot)+dim(W+W^bot)=dim(W)+dim(W^bot) $
Mit $V=W oplus W^bot$ folgt:
$ dim(V)=dim(W)+dim(W^bot) $
Kombiniert man diese Aussage mit Lemma 2.14, so folgt:
$ dim(W^bot)=dim(W_0) $


In der mit der Aufgabe gelieferten Definition von $W^bot$ haben wir geliefert bekommen, dass für ein $w^bot in W^bot$ gilt: $f=ip(w^bot,dot) in W^0$

Mit der Gleichheit der Dimensionen folgt, dass es keine anderen Funktionen in $W^bot$ geben kann. Es folgt:

$ W^0={f in V^*| f=ip(w^bot,dot), w^bot in W^bot} $ #endproof

= Teilaufgabe iii)
Sei:

- $B:={w_1,dots,w_k}$ eine k-dimensionale Basis von $W$ mit $k<=n$
- $C:={w_(k+1),dots,w_n}$ eine n-k-dimensionale Basis von $tilde(W)$. Die Dimension von $C$ folgt aus der Eigenschaft der direkten Summe. 

Sowohl $B$ wie auch $C$ müssen a priori keine Orthogonal- oder Orthonormalbasen sein.

Aufgrund der direkten Summe ist $B union C$ eine Basis von $V$.

Man wähle für beliebige Vektoren 
$ v:=sum_(i=0)^n lambda_i w_i in V $ und $ w:=sum_(j=0)^n mu_j w_j in V $
das folgende Skalarprodukt:
$ ip(v,w):=delta_(i j) sum_(i=1)^n sum_(j=1)^n lambda_i overline(mu)_j ip(w_i,w_j)_"S"  $

Hierbei bezeichne $ip(dot,dot)_S$ das Standardskalarprodukt im $RR^n$ bzw. $CC^n$. 

#h(1cm)

#italic("Auf der nächsten Seite geht es weiter!
Bis dahin noch einen Bonbon für den kleinen Hunger zwischendurch:") #emoji.candy

#zwischproof[
Wir beweisen nun, dass unsere Konstruktion ein Skalarprodukt ist.

#bold("Sesquilinearität")

Seien wir mit folgenden Vektoren aus $V$ gesegnet #emoji.face.halo:
$ v_1:=sum_(i=1)^n alpha_i w_i #h(1cm) v_2:=sum_(i=1)^n beta_i w_i #h(1cm) w_1:=sum_(j=0)^n gamma_i w_i #h(1cm) w_2:=sum_(j=0)^n chi_i w_i $

Spendieren wir uns zusätzlich auch noch ein Körperelement $xi in K$.

Dann gilt:
$ ip(v_1+v_2,w)=ip(sum_(i=1)^n (alpha_i+beta_i) w_i,w)=sum_(i=1)^n (alpha_i+beta_i) overline(mu)_i ip(w_i,w_i)_S $
$ =sum_(i=1)^n alpha_i overline(mu)_i ip(w_i,w_i)_S + sum_(i=1)^n beta_i overline(mu)_i ip(w_i,w_i)_S=ip(v_1,w)+ip(v_2,w) $

Analog gilt:
$ ip(v,w_1+w_2)=ip(v,sum_(i=1)^n (gamma_i+chi_i) w_i)=sum_(i=1)^n lambda_i (overline(gamma)_i+overline(chi)_i) ip(w_i,w_i)_S $
$ =sum_(i=1)^n lambda_i overline(gamma)_i ip(w_i,w_i)_S + sum_(i=1)^n lambda_i overline(chi)_i ip(w_i,w_i)_S=ip(v,w_1)+ip(v,w_2) $

Ferner gilt:
$ ip(xi v,w)=ip(sum_(i=1)^n xi lambda_i w_i,w)=sum_(i=1)^n xi lambda_i overline(mu)_i ip(w_i,w_i)=xi sum_(i=1)^n lambda_i overline(mu)_i ip(w_i,w_i)=xi ip(v,w) $

Schließlich gilt auch noch:
$ ip(v,xi w)=ip(v,sum_(i=1)^n xi mu_i w_i)=sum_(i=1)^n lambda_i overline(xi dot mu)_i ip(w_i,w_i)=overline(xi) sum_(i=1)^n lambda_i overline(mu)_i ip(w_i,w_i)=overline(xi) ip(v,w) $

Somit gilt die Sesquilinearität. $checkmark$

#bold("Hermitizität")

Die Hermitizität folgt aus den Rechenregeln für die komplexe Konjugation:
$ overline(ip(w,v))=overline(sum_(i=0)^n mu_i overline(lambda)_i ip(w_i,w_i)_S)=sum_(i=0)^n overline(mu_i) overline(overline(lambda_i)) overline(ip(w_i,w_i)_S)=sum_(i=0)^n overline(mu)_i lambda_i ip(w_i,w_i)_S=ip(v,w) #h(5mm) checkmark $

#bold("Positive Definitheit")

Die erste Eigenschaft der positiven Definitheit folgt aus der positiven Definitheit des Standardskalarproduktes unter Berücksichtigung des Umstandes, dass die Basisvektoren ungleich Null sind:
$ ip(v,v)=sum_(i=1)^n lambda_i overline(lambda_i) ip(w_i,w_i)_S=sum_(i=1)^n underbrace(|lambda_i|^2,>=0) underbrace(ip(w_i,w_i)_S,>0) $

Somit gilt $ip(v,v)=0$ auch genau dann, wenn für alle $i in {1,dots,n}$ $lambda_i=0$ gilt, d.h. $v=0$ gilt. $checkmark$]

Nun müssen wir noch zeigen, dass mit unserem Skalarprodukt für ein beliebiges $w in W$ und ein beliebiges $tilde(w) in tilde(W)$ gilt: $ip(tilde(w),w)=0$.

Seien nun $w$ und $tilde(w)$ bezüglich ihrer Basen $B$ bzw. $C$ wie folgt dargestellt:
$ w:=sum_(i=1)^k lambda_i w_i #h(2cm) tilde(w):=sum_(i=k+1)^n mu_i w_i $
Nun folgt, dass mit unserem Skalarprodukt gilt:
$ ip(tilde(w),w)=delta_(i j) sum_(i=1)^k sum_(j=k+1)^n lambda_i overline(mu)_i ip(w_i,w_j)=0 $

Da $W$ und $tilde(W)$ sowie $w in W$ und $tilde(w) in tilde(W)$ beliebig gewählt wurden, folgt, dass es für jedes Komplement zu $W$ ein Skalarprodukt existiert, sodass dieses Komplement zum orthogonalen Komplement wird. #endproof



