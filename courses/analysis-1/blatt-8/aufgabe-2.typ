#set document(title: "Übung 8, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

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

#align(center, text(size: 22pt)[Übung 8, Aufgabe 2])
#align(center, text(size: 16pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

#v(20pt)

=== Vorwort:
Der Beweis für die Konvergenz und Divergenz der Reihe   
$
sum_(k = 1)^infinity 1/k^alpha, #h(10pt) alpha in RR
$
wurde aus Aufgabe 1 übertragen. 

#underline("Beweis"):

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

\

= Aufgabe a 

$
sum_(k = 1)^infinity alpha^(log k)
$

Verwende das Kriterium aus Aufgabe 1. Dann gilt 
$
L_k = - (log alpha^(log k))/(log k) &> 1 \
- (log alpha dot log k)/(log k) &> 1 \
- log alpha &> 1 \
log alpha &< -1 \
alpha &< 1/e
$

Die Reihe konvergiert für alle $alpha < 1/e$ und divergiert für alle $alpha >= 1/e$.

= Aufgabe b 

$
sum_(k = 2)^infinity alpha^(log log k)
$
Wir formen den Term zuerst um.
$
alpha^(log log k) \ 
= exp(log alpha^(log log k)) \ 
= exp(log alpha dot log log k) \
= exp(log log k^(log alpha)) \
= log k^(log alpha) \
= log k^(-log 1/alpha) \
= 1/(log k ^(log 1/alpha))
$

Definiere   
$
c := log 1/alpha
$
Dann ist die Reihe definiert als: 
$
sum_(k = 2)^infinity 1/(log k)^c
$
Wir betrachten nun zwei Fälle:
=== Fall 1: $c < 0$ oder $c = 0$
Ist c gleich Null, erhalten wir eine konstante Folge und da die Folge kein Nullfolge ist, divergiert die Reihe. Ist $c < 0$ erhalten wir 
$
sum_(k = 2)^infinity (log k)^abs(c)  
$
Da die Folge in diesem Fall auch keine Nullfolge ist, divergiert die Reihe auch hier.
=== Fall 2: $c > 0$
Für diesen Fall zeigen wir, dass die Reihe Majorant der harmonischen Reihe ist. Es soll also ab einem $k_0$ gelten: 
$
1/(log k)^c > 1/k
$
#underline("Beweis"):
$
1/(log k)^c &> 1/k \
(log k)^c &< k \
log k &< k^(1/c)
$
Dies ist ab einem $k_0$ wahr, denn nach 14.11.a wächst der Logarithmus langsamer als jede Potenz. Somit ist die Reihe ein Majorant von der harmonischen Reihe und divergiert somit auch für $c > 0.$

Wir haben somit gezeigt, dass die Reihe für jeden beliebigen Wert $c$ und somit auch für jeden beliebigen Wert $alpha$ divergiert.

= Aufgabe c 
$
sum_(k = 2)^infinity 1/(k dot (log k)^alpha)
$
Betrachte die ersten Glieder der Reihe   
$
1/(2 (log 2)^alpha) + 1/(3 (log 3)^alpha ) + 1/(4 (log 4)^alpha ) + 1/(5 (log 5)^alpha ) + 1/(6 (log 6)^alpha ) + 1/(7 (log 7)^alpha ) +1/(8 (log 8)^alpha ) + ...
$
Wir konstruieren einen Majoranten zu dieser Folge indem wir die Glieder nach oben abschätzen.
$
1/(2 (log 2)^alpha) + 1/(2 (log 2)^alpha ) + 1/(4 (log 4)^alpha ) + 1/(4 (log 4)^alpha ) + 1/(4 (log 4)^alpha ) + 1/(4 (log 4)^alpha ) +1/(8 (log 8)^alpha ) + ... \
= 2/(2 (log 2)^alpha ) + 4/(4 (log 4)^alpha ) +1/(8 (log 8)^alpha ) + ... \
$
Wir erhalten die Folge $s_(text("maj"))$ mit   
$
s_(text("maj")) = sum_(k = 1)^infinity (2^k)/(2^k (log 2^k)^alpha) \
= sum_(k = 1)^infinity 1 / ((log 2^k)^alpha) \
= sum_(k = 1)^infinity 1 / (k log 2)^alpha \
= sum_(k = 1)^infinity 1 / (k^alpha (log 2)^alpha) \
= 1/(log 2)^alpha sum_(k = 1)^infinity 1/k^alpha 
$
Also  
$
s_(text("maj")) = 1/(log 2)^alpha sum_(k = 1)^infinity 1/k^alpha
$
Wir konstruieren außerdem einen Minoranten    
$
1/(2 (log 2)^alpha) + 1/(4 (log 4)^alpha ) + 1/(4 (log 4)^alpha ) + 1/(8 (log 8)^alpha ) + 1/(8 (log 8)^alpha ) + 1/(8 (log 8)^alpha ) +1/(8 (log 8)^alpha ) + ... \
= 1/(2 (log 2)^alpha) + 2/(4 (log 4)^alpha ) + 4/(8 (log 8)^alpha ) + ...
$
Wir erhalten die Folge $s_(text("min"))$ mit    
$
s_(text("min")) = sum_(k = 1)^infinity 2^(k-1)/(2^k (log 2^k)^alpha) \
= sum_(k = 1)^infinity 1/(2 (log 2^k)^alpha) \ 
= sum_(k = 1)^infinity 1/(2 (k log 2)^alpha) \ 
= sum_(k = 1)^infinity 1/(2 k^alpha (log 2)^alpha) \ 
= 1/(2 (log 2)^alpha) sum_(k=1)^infinity 1/k^alpha
$

Für $alpha > 1$ konvergiert die Reihe, da wir einen Majoraten $s_(text("maj"))$ gefunden haben der für $alpha > 1$ ebenfalls divergiert. Für $alpha <= 1$ divergiert die Reihe, da wir einen Minoranten $s_(text("min"))$, welche für $alpha <= 1$ ebenfalls divergiert.

= Aufgabe d 
Wir verwenden das Kriterium aus Aufgabe 1, um absolute Konvergenz zu beweisen.

Wir verwenden dazu auch den Betrag der Reihe aus der Aufgabe.

$
a_k = (log(k+1) - log k) / k \
$
$
L_k = - (log a_k)/(log k)
$
Einsetzen ergibt
$
- log((log(k+1) - log k)/k)/(log k) > 1 \
log((log(k+1) - log k)/k) < log 1/k \
(log(k+1) - log k) / k < 1/k \
log(k+1) - log k < 1 \
log((k+1)/k) < 1 \
(k+1)/k < e \
k + 1 < e k \
1 < e k -k \
1 < k(e-1) \
k > 1/(e-1) \
checkmark
$
Da $k$ bei 1 startet ist diese Aussage immer wahr. Da das Kriterium erfüllt ist konvergiert die Reihe. Da wir den Betrag der Reihe betrachtet haben konvergiert die Reihe absolut.