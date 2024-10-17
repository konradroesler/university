#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 9,
  problem-number: 2,
  doc
)

Wir freuen uns auf eine Hinrichtung #emoji.arrow.r und eine Rückrichtung #emoji.arrow.l!

= #emoji.arrow.r #emoji.arrow.r #emoji.arrow.r 
Sei $A$ positiv definit. #emoji.thumb.up

Nach Lemma 3.26 ist $A$ diagonalisierbar. Somit zerfällt nach Satz 2.2 das charakteristische Polynom von $A$ in $n$ Linearfaktoren.

Nach Satz 3.28 sind die Eigenwerte $tilde(lambda)_1,dots,tilde(lambda)_n$ von $A$ positiv und reellwertig. 

Folglich hat das charakteristische Polynom von $A$ die folgende Form:
$ p_A (lambda)=(tilde(lambda)_1-lambda) dot dots dot (tilde(lambda)_n-lambda) $
Ausmultiplizieren ergibt, dass die Vorzeichen von $a_0,a_2,a_4$, etc. positiv sind (da sich jeweils zwei Minuse gegenseitig aufheben) und dass die Vorzeichen von $a_1,a_3,a_5$,etc. negativ sind (da hier jeweils eine ungerade Anzahl an Minusen zusammenmultipliziert werden). Somit gilt:
$ p_A (lambda)=(-1)^n lambda^n+a_(n-1) lambda^(n-1)+dots+a_1 lambda+a_0 $
, wobei $a_j>0$ für alle geraden $a_j$ mit $j in {0,dots,n-1}$ gilt und $a_j<0$ für alle ungeraden $a_j$ mit $j in {0,dots,n-1}$ gilt.


Dies ist die Aussage, die gefolgert werden sollte. $checkmark$ 

= #emoji.arrow.l #emoji.arrow.l #emoji.arrow.l
Sei das charakteristische Polynom in der von der Aufgabenstellung beschriebenen Form. #emoji.thumb.up

Per Aufgabenstellung ist $A$ hermitesch und daher nach Lemma 3.26 auch diagonalisierbar. Somit zerfällt das charakteristische Polynom von $A$ nach Satz 2.2 in $n$ Linearfaktoren über $K$, sodass gilt:
$ p_A (lambda)=(tilde(lambda)_1-lambda) dot dots dot (tilde(lambda)_n-lambda)=(-1)^n lambda^n+a_(n-1) lambda^(n-1)+dots+a_1 lambda+a_0 $

Im weiteren Verlauf des Beweises der Rückrichtung werden wir nun begründen, weshalb alle Eigenwerte reell sind, sehen wieso alle Eigenwerte positiv sein müssen und schlussendlich folgern, dass $A$ positiv definit sein muss. 

== Alle Eigenwerte sind reell #emoji.magnify
Sei $lambda in K$ ein Eigenwert von $A$ und $v$ ein dazugehöriger Eigenvektor. Dann gilt:
$ overline(lambda) v^H v=v^H overline(lambda) v=(lambda v)^H v= (A v)^H v=v^H A^H v=v^H A v=v^H lambda v=lambda v^H v ==> overline(lambda)=lambda $
Es folgt, dass $lambda in RR$ gelten muss. $checkmark$

== Positivität der Eigenwerte #emoji.flower.hibiscus
/*
Im Grunde hat dieser Teil des Beweises nichts mehr mit Eigenwerten zu tun. Wir beweisen nämlich allgemein induktiv, dass eine Polynomfunktion der Form $ f_n (lambda):=(-1)^n lambda^n+a_n_(n-1) lambda^(n-1)+dots+a_n_1 lambda+a_n_0 $ mit $a_n_j>0$ für gerade $j$ und $a_n_j<0$ für ungerade $j$, welche in Linearfaktoren zerfällt, keine negativen Nullstellen hat. Hierzu nun eine Induktion über $n$:

=== Induktionsanfang #emoji.chicken.egg
$n=0$: Dann gilt $f_0 (lambda)=a_0_0$. Per Bedingung gilt $a_0_0>0$. $f_0$ hat auch genau dann eine Nullstelle, wenn $a_0_0=0$ gilt. Dies kann per Konstruktion nicht der Fall sein, also hat $f_0 (lambda)$ keine negativen Nullstellen. $checkmark$

=== Induktionsvoraussetzung #emoji.chicken.baby
Es gelte für eine beliebige Polynomfunktion n-ten Grades mit den entsprechend richtigen Vorzeichen vor den geraden und ungeraden Koeffizienten:
$ f_n (lambda)=(tilde(lambda)_1-lambda) dot dots dot (tilde(lambda)_n-lambda) ==> forall i in {1,dots,n}: tilde(lambda)_i>0 $

D.h. alle Eigenwerte der Polynomfunktion $n$-ten Grades seien positiv und reell.

=== Induktionsschritt #emoji.chicken.head

Da die Polynomfunktion per Beweisaussage in Linearfaktoren zerfällt, können wir eine Nullstelle aus der Funktion $n+1$-sten Grades rausfaktorisieren und wir erhalten das Produkt einer Polynomfunktion $n$-ten Grades und einer Nullstelle:
$ f_(n+1) (lambda)=f_n (lambda) dot  (tilde(lambda)_(n+1)-lambda) $$ =((-1)^n lambda^n+a_n_(n-1) lambda^(n-1)+dots+a_n_1 lambda+a_n_0) dot (tilde(lambda)_(n+1)-lambda)=R+a_n_0 dot tilde(lambda)_(n+1) $
Hierbei bezeichne $R$ die Summe aller weiteren Summanden von $f_(n+1) (lambda)$; das einzige Interessante an diesen Summanden ist der Umstand, dass sie alle mindestens einen Faktor $lambda$ enthalten. 

Betrachten wir nun $a_(n+1)_0=a_n_0dot tilde(lambda)_(n+1)$. Per Induktionsvoraussetzung ist $a_n_0$ positiv und per Beweisaussage soll auch $a_(n+1)_0$ positiv sein. Folglich muss auch $tilde(lambda)_(n+1)$ positiv sein. $checkmark$

Somit haben wir die angestrebte Aussage erhalten und die Rückrichtung abgeschlossen. #emoji.camping
#endproof


/*
== Alte Ideen, die sich mal gut anhörten
#text(fill: red, [Eine sehr gute Frage, die ich noch nicht zu beantworten vermag])

Wir untersuchen $a_0$, $a_1$ und $a_(n-1)$, ehe wir aus unseren Erkenntnissen die Positivität aller Eigenwerte folgern können.

=== Betrachte $a_0$
Durch Ausmultiplizieren erhält man, dass gilt:
$ a_0=product_(i=1)^n tilde(lambda)_i $ 
Da $a_0>0$ gilt, folgt, dass kein Eigenwert gleich Null ist und nur eine gerade Anzahl an Eigenwerten negativ sein darf.

Angenommen, es gäbe $2m<=n$ solche negative Eigenwerte, so dass, die Anfangsbedingung dieser Beweisrichtung nicht verletzt werden würde. O.B.d.A. (aufgrund der Beliebigkeit der Reihenfolge der Bennenung der Eigenwerte) handele es sich hierbei um die Eigenwerte $tilde(lambda)_1,dots,tilde(lambda)_(2m)$.

=== Betrachte $a_1$
Durch weiteres Ausmultiplizieren erhält man, dass gilt:
$ a_1=-sum_(i=1)^n (product_(j=1)^n tilde(lambda)_j)/tilde(lambda)_i=-product_(j=1)^n tilde(lambda)_j sum_(i=1)^n 1/tilde(lambda)_i=-a_0 sum_(i=1)^n 1/tilde(lambda)_i $
Mit der Positivität von $a_0$ folgt folgende Bedingung, die gelten muss, um die Anfangsbedingung dieser Beweisrichtigung zu erfüllen:
$ a_1<0 <==> sum_(i=1)^n 1/tilde(lambda)_i>0  $

=== Betrachte $a_(n-1)$
Durch weiteres Ausmultiplizieren erhält man, dass gilt:
$ a_(n-1)=(-1)^(n-1) sum_(i=1)^n tilde(lambda)_i ==> sum_(i=1)^n tilde(lambda)_i>0 $

=== Folgerungen aus der Betrachtung von $a_1$ und $a_(n-1)$

#text(fill: red,[Dies gilt nicht! Beispiel $2$, $1/2 $, $-1$ und $-1$.])

Wir beweisen per vollständiger Induktion über $n$, dass für $x_i in RR without {0}$ gilt: $ sum_(i=1)^n x_i>0 "und" sum_(j=1)^n 1/x_j>0 ==> forall i in {1,dots,n}: x_i>0 $

#bold("Induktionsanfang"): $n=1$: Dann folgt direkt, dass $x_1>0$ gelten muss. 

#bold("Induktionsvoraussetzung"): Es gilt:
$ sum_(i=1)^n x_i>0 "und" sum_(j=1)^n 1/x_j>0 ==> forall i in {1,dots,n}: x_i>0 $

#bold("Induktionsschritt"): $n -> n+1$: Es gilt:
$ sum_(i=1)^(n+1) x_i>0 "und" sum_(j=1)^(n+1) 1/x_j>0 $
Falls $x_(n+1)$ positiv ist, wendet man einmal die Induktionsvoraussetzung an und hat nichts mehr zu zeigen. 

Falls $x_(n+1)$ negativ ist, so folgt aus den beiden Bedingungen, dass gelten muss:
$ |x_(n+1)|<sum_(i=1)^n x_i "und" |1/x_(n+1)|<sum_(j=1)^n 1/x_j $
Aus der zweiten Bedingung folgt durch Umstellen, dass gelten muss:
$ 1/(sum_(j=1)^n 1/x_j)<|x_(n+1)|<sum_(i=1)^n x_i $
Multiplikation mit $sum_(j=1)^n 1/x_j$ ergibt:
$ 1<(sum_(i=1)^n x_i)dot (sum_(j=1)^n 1/x_j)=sum_(i=1)^n sum_(j=1)^n x_i/x_j  $




/*$ ==> a_1=underbrace(-underbrace((tilde(lambda)_(2m+1) dot dots dot tilde(lambda)_n),">0") underbrace(sum_(i=1)^(2m) (product_(j=1)^(2m) tilde(lambda)_j)/tilde(lambda)_i,"<0"),">0") underbrace(-underbrace((tilde(lambda)_1 dot dots dot tilde(lambda)_(2m)),">0") underbrace(sum_(i=2m+1)^n (product_(j=2m+1)^n tilde(lambda)_j)/tilde(lambda)_i,>0),"<0") $
Folglich muss gelten:
$ (tilde(lambda)_(2m+1) dot dots dot tilde(lambda)_n) sum_(i=1)^(2m) (product_(j=1)^(2m) tilde(lambda)_j)/tilde(lambda)_i <(tilde(lambda)_1  dot dots dot tilde(lambda)_(2m)) sum_(i=2m+1)^n (product_(j=2m+1)^n tilde(lambda)_j)/tilde(lambda)_i  $


*/
*/

= Alternative $#emoji.arrow.l$

== relle Eigenwerte
$
"wie du"
$

== positive Eigenwerte*/
Sei $lambda$ ein Eigenwert von $A$, d.h. es gilt: $p_A (lambda) = 0$ #emoji.thumb

Ausgeschrieben erhält das charakteristische Polynom die folgende Form, wobei für die ungeraden $k$ $a_k<0$ gelte und für die geraden $k$ $a_k>0$ gelte:
$
p_A (lambda) = sum_(k = 0)^n a_k lambda^k = 0
$
Sei $tilde(lambda) := - lambda$. 

Also gilt für das charakteristische Polynom:
$
p_A (lambda) = sum_(k = 0)^n a_k (- tilde(lambda))^k = sum_(k = 0)^n (-1)^k a_k tilde(lambda)^k, quad "sei" a_k^' := (-1)^k a_k
$

Es folgt, dass wenn $k$ gerade ist (und somit $a_k>0$ gilt):
$ a_k^' = (-1)^k a_k = a_k > 0 quad checkmark #emoji.face.happy $
Auch folgt, wenn $k$ ungerade ist (und somit $a_k<0$ gilt):
$ a_k^' = (-1)^k a_k = -a_k > 0 quad checkmark  #emoji.face.beam$

Also gilt für alle $k$, dass gilt: $a_k^' > 0$. Daher gilt (mit $lambda$ reell und $a_0 eq.not 0$):
$
p_A (lambda) = sum_(k = 0)^n a_k^' tilde(lambda)^k=0 ==> tilde(lambda) <0 ==> lambda>0 #h(5mm) #emoji.camping
$#endproof
