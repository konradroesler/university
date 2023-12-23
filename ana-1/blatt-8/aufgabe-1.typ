#set document(title: "Übung 8, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern", size: 12pt)

#show heading: it => {
  if it.level == 1 {
    set text(size: 18pt)
    it
    v(6pt)
  } else if it.level == 2 {
    set text(size: 16pt)
    it
    v(4pt)
  } else if it.level >= 3 {
    set text(size: 14pt)
    it 
    v(2pt)
  }
}

#align(center, text(size: 22pt)[Übung 8, Aufgabe 1])
#align(center, text(size: 16pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

#v(20pt)

= Aufgabe a 
Gilt $limits(lim)_(k arrow infinity) inf L_k > 1$, so existiert nach Definition des Limes ein $k_0$, ab dem für alle $k >= k_0$ die Aussage $inf L_k > 1$ gilt. Ist das Infimum, also eine untere Schranke größer als eins, dann ist auch jedes $L_k$ größer als eins. Wähle also ein $k_0$, so dass für jedes $k > k_0$ gilt:
$
L_k > 1
$ 
Dann können wir die Definition einsetzen und  nach $a_k$ umformen.
$
L_k &> 1 \
- (log a_k)/(log k) &> 1 \
(log a_k)/(log k) &< -1 \
log a_k &< - log k \
log a_k &< log 1/k \
a_k &< 1/k
$
Wir beweisen nun, dass diese Aussage zur Konvergenz führt. Wir finden ein $alpha  > 1$ so dass 
$
a_k < 1/k^alpha < 1/k
$
gilt. Die Reihe 
$
sum_(k = 2)^infinity 1/k^alpha text("konvergiert für alle") alpha > 1
$
#underline("Beweis"): \

Betrachte die ersten Glieder der Reihe 

$
1/2^alpha + 1/3^alpha + 1/4^alpha + 1/5^alpha + 1/6^alpha + 1/7^alpha + ...
$
Wir schätzen die Terme ab 
$
1/2^alpha + 1/2^alpha + 1/4^alpha + 1/4^alpha + 1/4^alpha + 1/4^alpha + 1/8^alpha ... \
= 2/2^alpha + 4/4^alpha + sum_(k = 3)^infinity 2^k/(2^k)^alpha
$
Betrachte die Reihe 
$
sum_(k = 3)^infinity 2^k/(2^k)^alpha &= sum_(k = 3)^infinity 2^k/2^(k dot alpha) \
&= sum_(k = 3)^infinity 2^k/2^(alpha dot k) \
&= sum_(k = 3)^infinity 2^k/(2^alpha)^k\
&= sum_(k = 3)^infinity (2/2^alpha)^k
$

Für $alpha > 1$ gilt $2 < 2^alpha$ und somit auch $2/2^alpha < 1$. Dann ist die Reihe eine geometrische Reihe und konvergiert nach Satz 6.4. Für $alpha <= 1$ divergiert die Reihe, da die Folge keine Nullfolge ist. \

Da die Aussage gilt und die Bedingung $a_k < 1/k^alpha$ ab einem $k_0$ erfüllt ist, ist die Reihe $sum_(k = 2)^infinity a_k$ ein Minorant von $sum_(k=2)^infinity 1/k^alpha$ und konvergiert deswegen.

= Aufgabe b  

Dann gilt ab diesem $k_0$
$
L_k &<= 1 \
- (log a_k)/(log k) &<= 1 \
(log a_k)/(log k) &>= -1 \
log a_k &>= -log k \
log a_k &>= log 1/k \
a_k &>= 1/k
$

Betrachte den Fall $a_k = 1/k$. Dann ist $a_k$ die harmonische Reihe welche wie bereits bekannt divergiert. Im Falle $a_k > 1/k$ ist die Reihe $sum_(k=2)^infinity a_k$ dann Majorant der harmonsichen Reihe und divergiert auch.



