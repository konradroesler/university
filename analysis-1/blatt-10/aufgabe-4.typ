#import "../utils.typ": bold, italic, page_header

#set document(title: "Übung 10, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 10, Aufgabe 4", "Konrad Rösler")

$
HH := {z in CC | "Im"(z) > 0}
$
Gegeben ist die Abbildung 
$
T: HH -> HH, space T(z) := -1/z
$

#bold[Abgeschlossenheit:] Wähle ein $z in HH$. Es ist zu zeigen: $T(z) in CC$
$
z in HH ==> "Im"(z) > 0
$
Es gilt 
$
T(z) = T(a + b i) = -1/(a + b i) = -(a-b i)/(a^2+b^2) = (-a + b i)/(a^2 + b^2) \
==> space b/(a^2 + b^2) > 0 space checkmark
$

#bold[Injektivität:] Wähle $z_1, z_2 in CC$. Es gilt 
$
T(z_1) = T(z_2) ==> -1/z_1 = -1/z_2 ==> -z_2 = -z_1 \
==> z_1 = z_2 ==> T "injektiv"
$

#bold[Surjektivität:] Wähle $z = a + b i in CC$ und $w = c + d i in CC$ mit $T(w) = z$
Dann soll gelten
$
a + b i = - 1/(c + d i)
$
Wir wollen die nötigen Werte für $c$ und $d$ herausfinden, um auf $a$ und $b$ zu kommen. Betrachte
$
a + b i &= -1/(c + d i) \
&= -(c  - d i)/(c^2 + d^2) \
&= (-c + d i)/(c^2 + d^2) \
a + b i &= -c/(c^2 + d^2) + d/(c^2 +d^2) i
$
Also gilt 
$
a = - c/(c^2 + d^2) space "und" space b = d/(c^2 + d^2)
$
Betrachte
$
b &= d / (c^2 + d^2) \
b c^2 + b d^2 &= d \
c^2 &= d/b - d^2 \
c &= sqrt(d/b - d^2)
$
Setze nun den Term für $c$ in die Gleichung für den Parameter $a$ ein
$
a &= - c/(c^2 + d^2) \
a c^2 + a d^2 &= - c \
- sqrt(d/b - d^2) &= (a d)/ b - a d^2 + a d^2 \
d/b - d^2 &= (a^2 d^2)/b^2
d b &= (a^2 + b^2) d^2 \ 
(d b)/(a^2 + b^2) &= d^2 \
d &= b/(a^2 + b^2)
$
Setze nun den Term für $d$ in die Gleichung für $c$ ein
$
c &= sqrt(d/b - d^2) \
&= sqrt(b/(a^2 + b^2) dot 1/b - b^2/(a^2 + b^2)^2) \
&= sqrt(b(a^2 + b^2)/(a^2 + b^2)^2 dot 1/b - b^2/(a^2 + b^2)^2 dot b/b) \
&= sqrt((a^2 b + b^3 - b^3)/((a^2 + b^2)^2 b)) \
&= sqrt(a^2/(a^2 + b^2)^2) \
&= a/(a^2 + b^2)
$
Wähle $c, d$ also so, dass die Gleichungen erfüllt sind. Somit existiert zu jedem $z$ in $HH$ ein $w$ in $HH$ mit $T(w) = z$. Somit ist $HH$ surjektiv.

Da $HH$ injektiv und surjektiv sowie abgeschlossen auf $HH$ ist, ist $T$ eine Bijektion.

