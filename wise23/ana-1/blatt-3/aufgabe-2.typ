#set document(title: "Blatt 3 Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")

#align(center, text("Aufgabe 2", size: 24pt, weight: 550))
#align(center, text("Konrad Rösler", size: 14pt))
#align(center, text(datetime.today().display("[day]. [month repr:long] [year]"), size: 14pt))

= Aufgabe a 
\
Sei $(a_n)_(n in NN)$ eine Folge für die Bedinung $forall n in NN: abs(a_n - a_(n+1)) <= c^n$, mit $0 <= c < 1$ und $c in RR$.

Mit 5.6.f.$alpha)$ wissen wir, dass die Folge $c^n$ für $0 <= c < 1$ gegen 0 konvergiert. Wir können dann den Grenzwert von $abs(a_n - a_(n+1))$ mitfilfe von $c^n$ abschätzen. 

Es gilt nach 5.12.a), dass $lim_(n arrow infinity) abs(a_n - a_(n+1)) <= lim_(n arrow infinity) c^n$, da $abs(a_n - a_(n+1))$ für alle $n in NN$, also gilt $lim_(n arrow infinity) abs(a_n - a_(n+1)) <= 0$. 

Weiterhin gilt für den Betrag auch 4.9.a, also $abs(a_n - a_(n+1) >= 0)$ für alle $n in NN$. Nach 5.12.b gilt nun $lim_(n arrow infinity) abs(a_n - a_(n+1)) >= 0$.

Es gilt also:
#align(center, $lim_(n arrow infinity) abs(a_n - a_(n+1)) <= 0 text(" und ") #h(8pt)lim_(n arrow infinity) abs(a_n - a_(n+1)) >= 0$)
#align(center, $arrow.double.long #h(10pt) lim_(n arrow infinity) abs(a_n - a_(n+1)) = 0$)

Der Abstand zwischen zwei aufeinanderfolgenden Werten der Folge $a_n$ konvergiert gegen 0. \

Die Folge $a_n$ ist somit eine Cauchy-Folge.

Damit die Folge eine Cauchy-Folge ist, muss dies aber für beliebige $a_n$ und $a_m$ gelten. Betrachten wir die beiden Differenzen $abs(a_n - a_(n+1))$ und $abs(a_(n+1) - a_(n+2))$. Diese Differenzen konvergieren jeweils gegen 0. Daraus folgt, dass auch die Differenz $abs(a_n - a(n+2))$ gegen 0 konvergiert, denn $abs(a_n - a_(n+1)) + abs(a_(n+1) - a_(n+2)) = abs(a_n - a_(n+2))$. Dies kann für alle beliebigen $abs(a_n - a_m)$ induktiv fortgeführt werden. Somit konvergiert die Differenz $abs(a_n - a_m)$ gegen 0 und ist eine Cauchy-Folge.

= Aufgabe b

== Fall 1 

Gilt $c = 1$, dann ist $c^n$ nach 5.6.f.$gamma)$ eine Konstante Folge mit dem Grenzwert 1. In diesem Fall können wir nicht mit Sicherheit sagen, ob $a_n$ eine Cauchy-Folge ist. \
Sei $a_n$ eine Cauchy-Folge, dann konvergiert die Differenz $abs(a_n - a_(n+1))$ gegen 0. Dies steht nicht im Widerspruch dazu, dass für die Differenz $abs(a_n - a_(n+1)) <= 1$ gilt. \
Die Folge ist jedoch nicht mit Sicherheit eine Cauchy-Folge, die Bedingung nicht fordert, dass die Differenz $abs(a_n - a_(n+1))$ nach 0 konvergiert.

== Fall 2

Gilt $c > 1$, dann ist $c^n$ nach 5.6.f.$beta)$ eine nicht beschränkte, also bestimmt divergente Folge. Auch in diesem Fall können wir nicht sicher sagen, ob $a_n$ eine Cauchy-Folge ist.

Für alle konstanten Folgen ist die Differenz zwei beliebiger Folgeglieder gleich 0, dies ist eine konvergente Folge.

Nach Satz 7.2 ist jede solche Folge dann auch ein Cauchy-Folge.

Eine solche Folge erfüllt auch die Bedingung $abs(a_n - a_(n+1)) <= c^n$, denn $0 <= c^n$ für $c > 1$.

$(a_n)$ kann also sowhol in Fall 1 als auch in Fall 2 eine Cauchy-Folge sein.
