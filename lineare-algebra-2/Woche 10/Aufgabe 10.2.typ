#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 10,
  problem-number: 2,
  doc
)

= Nachweis des Schwerpunktes
Wir dürfen Existenz und Eindeutigkeit des Schwerpunktes sowie die Beliebigkeit des Aufpunktes $P_0$ beweisen:

== Existenz:
Für alle $i in {0,dots,k-1}$ gilt aufgrund der Vektorraumaxiome für ein beliebiges $tilde(mu)_i in [0,1]$ $arrow(P_i P_(i+1)) in V ==> tilde(mu)_i arrow(P_i P_(i+1)) in V$. Ferner gilt aufgrund der Vektorraumaxiome dann auch:
$ arrow(P_i P_(i+1)) in V #h(5mm) forall i in {0,dots, k-1} ==> sum_(i=1)^k (sum_(j=i)^k mu_j) arrow(P_(i-1) P_i) in V  $
Daher ist folgende Definition von $S$ sinnvoll:
$ S:=P_0+sum_(i=1)^k (sum_(j=i)^k mu_j) arrow(P_(i-1) P_i) $
Etwas Umformen ergibt:
$ sum_(i=1)^k (sum_(j=i)^k mu_j) arrow(P_(i-1) P_i) =mu_1 arrow(P_0 P_1)+mu_2 arrow(P_0P_1)+dots+mu_k arrow(P_(k-1) P_k)=sum_(i=1)^k mu_i sum_(j=0)^(i-1) arrow(P_j P_(j+1))=sum_(i=1)^k mu_i arrow(P_0 P_i) $

Somit erhalten wir:
$ S=P_0+sum_(i=1)^k mu_i arrow(P_0 P_i) ==> arrow(P_0 S)=sum_(i=1)^k mu_i arrow(P_0 P_i) #h(5mm) checkmark $

== Beliebigkeit des Aufpunktes $P_0$
Seien $P_0 in A(V)$ und $P_0 ' in A(V)$. Es gilt:
$ arrow(P_0' S)=arrow(P_0 ' P_0) +arrow(P_0 S)=arrow(P_0 ' P_0)+sum_(i=1)^k mu_i arrow(P_0 P_i)=arrow(P_0 ' P_0)+sum_(i=1)^k mu_i (arrow(P_0 P_0 ')+arrow(P_0 ' P_i)) $
$ =arrow(P_0 ' P_0)+sum_(i=1)^k mu_i arrow(P_0 P_0 ')+sum_(i=1)^k arrow(P_0 ' P_i)=arrow(P_0 ' P_0)+arrow(P_0 P_0 ')+sum_(i=1)^k arrow(P_0 ' P_i)=sum_(i=1)^k arrow(P_0 ' P_i) $
Somit folgt, dass der Aufpunkt $P_0$ tatsächlich beliebig ist. $checkmark$

== Eindeutigkeit:
Seien $S_1$, $S_2$ zwei Schwerpunkte, d.h. es gilt:
$ arrow(P_0 S_1)=sum_(i=1)^k mu_i arrow(P_0 P_i)=arrow(P_0 S_2) $
Addition von $P_0$ zu allen drei Teilen der Gleichung ergibt:
$ arrow(P_0 S_1)+P_0=sum_(i=1)^k mu_i arrow(P_0 P_i)+P_0=arrow(P_0 S_2)+P_0 $
$ ==> S_1=sum_(i=1)^k mu_i arrow(P_0 P_i)+P_0=S_2 $
Hieraus folgt, dass der Schwerpunkt $S$ tatsächlich eindeutig ist (und damit die Gesetze der Physik nicht neu geschrieben werden müssen #emoji.rocket) $checkmark$

= Ringschluss #emoji.train
== #emoji.a $==> $ #emoji.b
Sei $M$ ein affiner Unterraum von $A(V)$ mit Aufpunkt $P_0$ und Richtung $U$, d.h. es gilt: 
$ M={Q in A(V)|exists u in U: Q=u+P_0} $ 

Seien $P_1, dots, P_n in M$ und $mu_1+dots+mu_n=1 $.

Hieraus folgt, dass für alle $i in {1,dots,n}$ ein $u_i in U$ existiert, sodass gilt:
$ P_i=u_i+P_0 ==> u_i=arrow(P_0 P_i) ==> mu_i u_i=mu_i arrow(P_0 P_i) $
Iteratives Anwenden dieser Regel ergibt:
$ sum_(i=1)^n mu_i u_i = sum_(i=1)^n mu_i arrow(P_0 P_i)=arrow(P_0 S) ==> S=P_0+sum_(i=1)^n mu_i u_i $
$ ==> S=sum_(i=1)^n mu_i (u_i+P_0) $
Die Summe $u_i+P_0$ ist per Definition in $M$, per Unterraumaxiom ist auch $mu_i (u_i+P_0)$ in $M$ und per weiterem Unterraumaxiom gilt auch $sum_(i=1)^n mu_i (u_i+P_0) in M$. Es folgt:
$ S in M #h(5mm) checkmark $

/*
== #emoji.b $==>$ #emoji.a

== #emoji.a $==>$ #emoji.cl
Da $M$ ein affiner Unterraum von $A(V)$ ist, gilt, dass die Dimension des kleinsten affinen Unterraums, der $P_1 in M$ und $P_2 in M$ enthält, kleiner gleich der Dimension von $M$ ist. 

== #emoji.cl $==>$ #emoji.a
*/


== #emoji.b $==> $ #emoji.cl

//Dann gilt:
//$ angle.l {P_1} union {P_2} angle.r_("aff")=angle.l {P_1} angle.r_("aff") $

Der kleinste Untervektorraum von $V$, der $P_1$ und $P_2$ enthält, ist der eindimensionale Untervektorraum $U="Span"{arrow(P_1P_2)} subset V$. 

Somit ergibt sich für die lineare Hülle, dass gilt:
$ angle.l {P_1} union {P_2} angle.r_("aff")={Q in A(V)| exists u in "Span"{arrow(P_1P_2)}: Q=u +P_1}={Q in A(V)| exists lambda in K: Q=lambda arrow(P_1P_2)+P_1} $

Für $lambda=0$ gilt $Q=P_1$ und für $lambda=1$ gilt $Q=P_2$, sodass dies tatsächlich ein affiner Unterraum ist, der $P_1$ und $P_2$ beinhaltet. Ferner hat dieser affine Unterraum Dimension Eins, was angesichts der Tatsache, dass ein affiner Unterraum der Dimension Null nur aus einem Punkt besteht, begründet, weshalb wir hier den kleinsten affinen Unterraum und somit die affine Hülle vorliegen haben. 

Setzen wir nun das beliebige $P_0$ aus der Definition des Schwerpunktes gleich $P_1$, setzen $k=3$ sowie $P_4=P_3=P_1$, wählen $mu_2=-mu_1$ und $mu_3=1$ und wenden die unser zentrales Ergebnis aus Abschnitt 1.1 an, so erhalten wir mit der Voraussetzung aus Äquivalenz (b):

$ S=P_1+ mu_1 arrow(P_1 P_2)+mu_2 underbrace(arrow(P_1 P_1),"=0")+mu_3 underbrace(arrow(P_1 P_1),"=0") =P_1+mu_1 arrow(P_1 P_2) in M, #h(5mm) mu_1 in K $

#text(fill:blue,[Anmerkung: Hätte der Aufgabensteller verlangt, dass die $mu_i$ aus (b) nicht-negativ zu sein haben, so hätten wir jetzt einige Probleme, da in diesem Fall $mu_1 in [0,1]$ gelten würde. Netterweise hat er auch negative relative Massen zugelassen (was auch immer das sein soll...), sodass man für alle $mu_1 in K$ eine "relative Masse" $mu_2$ finden kann, sodass $mu_1+mu_2=1$ gilt.])

Somit ist die Menge aller möglichen Punkte $S$ gleich der Menge der Punkte in $angle.l {P_1} union {P_2} angle.r_("aff")$. Es folgt die Aussage (c). $checkmark$

== #emoji.cl $==> $ #emoji.a
Sei $M subset.eq A(V)$ und für beliebige Punkte $P_1,P_2 in M$ gelte:
$ angle.l {P_1} union {P_2} angle.r_("aff")={Q in A(V)| exists u in "Span"{arrow(P_1P_2)}: Q=u +P_1} subset.eq M $
(Siehe den letzten Abschnitt bezüglich der Gleichheit; die Argumentation leitet sich an der Stelle nicht von (b) ab und ist daher auch in diesem Teil des Ringschlusses gültig.)

An dieser Stelle wieder eine Zwischenüberlegung:
#zwischproof[Die folgende Menge ist ein affiner Unterraum von $A(V)$:
$ union.big_(P_1,P_2 in M)  angle.l {P_1} union {P_2} angle.r_("aff") $

#italic("Beweis"): 

Sei der Untervektorraum $U$ wie folgt definiert: $ U:={arrow(P_1 P_2) in V|P_1,P_2 in  union.big_(P_1,P_2 in M)  angle.l {P_1} union {P_2} angle.r_("aff")} $ Diese Menge ist ein Untervektorraum von $V$, wie wir anhand der Untervektorraumaxiome nachprüfen werden:

Da ein affiner Unterraum per Definition nicht leer ist, ist auch die affine Hülle nicht leer und somit ist $U$ auch nicht leer. $checkmark$

Gilt $arrow(P_1 P_2) in U$ und $arrow(P_2P_3) in U$, so folgt, da $P_1,P_2,P_3 in union.big_(P_1,P_2 in M)  angle.l {P_1} union {P_2} angle.r_("aff")$ gilt, dass gilt: $arrow(P_1P_3) in U$. Hiermit folgt die Abgeschlossenheit bezüglich der Addition. $checkmark$

Für die Untersuchung der skalaren Multiplikation ist es hilfreich, folgende Mengengleichheit in Erinnerung zu rufen, welche für beliebige $P_1,P_2 in M$ gilt:
$ angle.l {P_1} union {P_2} angle.r_("aff")={Q in A(V)| exists lambda in K: Q=lambda arrow(P_1P_2)+P_1} $

Gilt nun $arrow(P_1 P_2) in U$ und $lambda in K$, so folgt mit ebendieser Mengengleichheit für alle $lambda in K$:

$ tilde(P_2):=lambda arrow(P_1 P_2)+P_1 in angle.l {P_1} union {P_2} angle.r_("aff") ==> lambda arrow(P_1 P_2) in U $
Dies begründet die Abgeschlossenheit bezüglich der skalaren Multiplikation. $checkmark$

Da $U$ ein Untervektorraum von $V$ ist, können wir den zugehörigen affinen Raum $A(U)$ konstruieren, wobei in der zugrundeliegenden Menge alle Punkte liegen, für die Verbindungsvektoren in $U$ existieren. Gemäß Konstruktion folgt dann direkt, dass die oben angegebene Menge gleich $A(U)$ ist. $checkmark$
]

Nach dieser Zwischenüberlegung genügt es zu zeigen, dass $A(U)=M$ gilt. Hierzu die folgende Behauptung:

#bold("Behauptung"): 
$ union.big_(P_1,P_2 in M)  angle.l {P_1} union {P_2} angle.r_("aff")=M $

#bold("Beweis der Mengengleichheit"):

Die Richtung "$subset.eq$" gilt aufgrund von Äquivalenzbehauptung (c) für jedes Element in der Vereinigung. Daher gilt: 
$ union.big_(P_1,P_2 in M)  angle.l {P_1} union {P_2} angle.r_("aff") subset.eq M $

Die Richtung "$supset.eq$" folgt auch relativ unmittelbar. Wähle hierzu ein beliebiges $P in M$ und bilde den affinen Unterraum folgenden affinen Unterraum, der gemäß (c) Teilmenge von $M$ ist:
$ angle.l {P} union {P} angle.r_("aff")={Q in A(V)| exists u in "Span"{arrow(P P)}: Q=u +P}={P} ==> P in union.big_(P_1,P_2 in M)  angle.l {P_1} union {P_2} angle.r_("aff")  $
Da dies für jedes $P in M$ gilt, folgt, dass gilt: $ union.big_(P_1,P_2 in M)  angle.l {P_1} union {P_2} angle.r_("aff") supset.eq M $
Per doppelter Inklusion folgt nun die Mengengleichheit, die wir zeigen wollten. $checkmark$

Mit der Zwischenüberlegung folgt, dass $M$ ein affiner Unterraum ist. Dies beendet auch unseren Ringschluss. #endproof

= Der $FF_2$ macht Probleme #emoji.detective
Sei $A(V)=FF_2^2$ und $M:={vec(1,1),vec(1,0),vec(0,1)}$. Dann ist c) erfüllt, aber b) gilt nicht.

== Beweis: c) ist erfüllt

Beweis durch systematisches Ausprobieren:

$ angle.l {vec(1,1)} union {vec(1,0)} angle.r_"aff"={vec(1,1)+s dot vec(1,0)|s in FF_2}={vec(1,1),vec(0,1)}subset.eq M $
$ angle.l {vec(1,1)} union {vec(0,1)} angle.r_"aff"={vec(1,1)+s dot vec(0,1)|s in FF_2}={vec(1,1),vec(1,0)} subset.eq M $
$ angle.l {vec(0,1)} union {vec(1,0)} angle.r_"aff"={vec(0,1)+s dot vec(1,0)|s in FF_2}={vec(0,1),vec(1,1)}subset.eq M $
Somit ist c) erfüllt. $checkmark$

== Beweis: b) ist nicht erfüllt
Beweis durch Gegenbeispiel. Sei $mu_1=mu_2=mu_3=1$, sodass folgt $mu_1+mu_2+mu_3=1$. Dann gilt:
$ 1 dot vec(1,0)+1 dot vec(0,1)+1 dot vec(1,1)=vec(0,0) in.not M $
Somit haben wir Punkte aus $M$ gefunden, sodass deren Schwerpunkt nicht in $M$ liegt. $checkmark$

== Beweisabschluss
Somit gilt die Äquivalenz $b) <==> c)$ nicht, wenn wir einen Körper der Charakteristik 2 vorliegen haben. #endproof