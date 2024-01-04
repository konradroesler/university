#import "../utils.typ": italic, bold, bolditalic 

#set document(title: "Übung 9, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

= Teilaufgabe a

Bezeichne den Körper der rationalen Funktionen als $K := (W, +, dot)$ und definiere $W$ als Menge aller Funktionen $f: RR -> RR, x arrow.bar f(x) := p(x) / q(x) "mit" p, q in P[x]$.

Definiere die Abbildungen
$ 
+: W -> W, space.thin (f, g) arrow.bar f + g \
dot: W -> W, space.thin (f, g) arrow.bar f dot g 
$
wobei $+$ und $dot$ die Verknüpfungen auf $RR$ sind.

Es sind alle Körpereigenschaften zu zeigen:

=== $(W, +)$ bildet eine abelsche Gruppe

#bold[Abgeschlossenheit:] Wähle zwei rationale Funktionen $f, g in W$, dann gilt $f + g in W$.
$
(f + g)(x) = f(x) + g(x) = a(x)/b(x) + c(x)/d(x) = (a(x)d(x) + c(x)b(x)) / (c(x) d(x)) in W space checkmark
$ 

#bold[Assoziativität:] zu zeigen: $f + (g + h) = (f + g) + h, space f, g, h in W$
$
f + (g + h) = a(x) / b(x) + (c(x) / d(x) + e(x) / f(x))  
$
aufgrund der Assoziativität der Addition in den reellen Zahlen folgt 
$
= (a(x) / b(x) + c(x) / d(x)) + e(x) / f(x) = (f + g) + h \
checkmark
$

#bold[Neutrales Element:] zu zeigen: $e in W: forall f in W: f + e = f$. Wähle $e = 0/1 = 0$, dabei gilt $0$ ist das Nullpolynom und $1$ das Einspolynom. Dann gilt für $f in W$:
$
(f + e)(x) = f(x) + e(x) = a(x) / b(x) + 0 = a(x) / b(x) = f(x) space checkmark
$

#bold[Inverses Element:] zu zeigen: $forall f in W backslash {0}: exists -f in W: f + (-f) = 0$
$
(f + (-f))(x) = f(x) + (-f(x)) = a(x) / b(x) + (-(a(x) / b(x))) = 0 space checkmark
$ 

#bold[Kommutativität:] zu zeigen: $forall f, g in W: f + g = g + f$
$
(f + g)(x) = f(x) + g(x) = a(x) / b(x) + c(x) / d(x) = c(x) / d(x) + a(x) / b(x) = g(x) + f(x) = (g + f)(x) \
checkmark
$

Somit ist $(W, +)$ eine abelsche Gruppe 

=== $(W, dot)$ ist eine abelsche Gruppe

#bold[Abgeschlossenheit:] Wähle zwei rationale Funktionen $f, g in W$, dann gilt $f dot g in W$.
$
(f dot g)(x) = f(x) dot g(x) = a(x)/b(x) dot c(x)/d(x) = (a(x) c(x)) / (b(x) d(x)) in W space checkmark 
$

#bold[Assoziativität:] zu zeigen: $f dot (g dot h) = (f dot g) dot h, space f, g, h in W$
$
f dot (g dot h) = a(x)/b(x) dot (c(x)/d(x) dot e(x)/f(x)) = (a(x)/b(x) dot c(x)/d(x)) dot e(x)/f(x) = (f dot g) dot h  
checkmark
$

#bold[Neutrales Element:] zu zeigen: $e in W: forall f in W: f dot e = f$. Wähle $e = 1/1 = 1$, dabei gilt: $1$ ist das Einspolynom. Dann gilt für $f in W$:
$
(f dot e)(x) = f(x) dot e(x) = a(x) / b(x) dot 0 = a(x) / b(x) = f(x) space checkmark
$

#bold[Inverses Element:] zu zeigen: $forall f in W backslash {0}: exists f^(-1) in W: f dot f^(-1) = 1$
$
(f dot f^(-1))(x) = f(x) dot (f^(-1)(x)) = a(x) / b(x) dot b(x) / a(x) = (a(x) b(x)) / (b(x) a(x)) = 1 space checkmark
$ 

#bold[Kommutativität:] zu zeigen: $forall f, g in W: f dot g = g dot f$
$
(f dot g)(x) = f(x) dot g(x) = a(x) / b(x) dot c(x) / d(x) = c(x) / d(x) dot a(x) / b(x) = g(x) dot f(x) = (g dot f)(x) \
checkmark
$

Somit ist $(W, dot)$ eine abelsche Gruppe.

=== Distributibgesetz

zu zeigen: $forall f, g, h in W: (f + g) dot h = f dot h + g dot h$
$
((f + g) dot h)(x) = (f(x) + g(x)) dot h(x) = (a(x)/b(x) + c(x)/d(x)) dot e(x)/f(x)
$
Aus der Distributivität der reellen Zahlen folgt
$
a(x)/b(x) dot e(x)/f(x) + c(x)/d(x) dot e(x)/f(x) = f(x) dot h(x) + g(x) dot h(x) = (f dot h + g dot h)(x) \
checkmark
$

Somit gelten die Distributivitätsgesetze für $(M, +, dot)$. Damit sind alle Körpereigenschaften nachgewiesen. $(W, +, dot)$ ist somit ein Körper.

= Teilaufgabe b

Definiere den Grad einer rationalen Funktion $f in W$ als die Differenz der Grade der Polynome $p, q in P[x]$ dessen Quotient $p/q$ die rationale Funktion $f$ bildet. Wir betrachten für die Definition Anordnung zweier Funktionen den Quotienten aus dem Monom höchsten Gerades des Zählers und dem Monom höchsten Gerades des Nenners, denn dieser Quotient bestimmt den Grenzwert der rationalen Funktion. Für eine rationale Funktion $f in W$ gilt dann
$
f(x) = a(x)/b(x), space a, b in P[x] \
f(x) = (a_0 + a_1 x + ... + a_n x^n)/(b_0 + b_1 x + ... + b_m x^m)
$
Dann wird im Kontext der Anordnung der Quotient 
$
(a_n x^n)/(b_m x^m) := L_f
$
betrachet. 

Definiere die Relationen 

$
< space.thin &:= {(f, g) in W times W | "wie unten definiert" } \
= space.thin &:= {(f, g) in W times W | "wie unten definiert" } \
> space.thin &:= {(f, g) in W times W | "wie unten definiert" }
$

Zwei rationale Funktionen $f, g in W$ sind genau dann gleich, wenn $f(x) = g(x), space.thin forall x in RR$ gilt. 

Für zwei rationale Funktionen $f, g in W backslash {0}$ gilt $f < g$, wenn 
#box(width: 100%, inset: (left: 1cm, right: 1cm), [
  1. $"Grad" f < "Grad" g and L_g > 0, forall x in RR^+$ 
  2. $"Grad" f = "Grad" g and L_g / L_f > 1, exists space.sixth x_0 in RR: forall space.sixth x >= x_0$
  3. $"Grad" f > "Grad" g and L_f < 0, forall x in RR^+$
])

Für zwei rationale Funktionen $f, g in W backslash {0}$ gilt $f > g$, wenn
#box(width: 100%, inset: (left: 1cm, right: 1cm), [
  1. $"Grad" f < "Grad" g and L_g < 0, forall x in RR^+$ 
  2. $"Grad" f = "Grad" g and L_f / L_g > 1, exists space.sixth x_0 in RR: forall space.sixth x >= x_0$
  3. $"Grad" f > "Grad" g and L_f > 0, forall x in RR^+$
])

Für das Nullpolynom $0$ als Spezialfall gilt für $f in W$
#box(width: 100%, inset: (left: 1cm, right: 1cm), [
  1. $exists x_0 in RR: forall x > x_0: f(x) > 0 ==> 0 < f$
  2. $exists x_0 in RR: forall x > x_0: f(x) < 0 ==> 0 > f$
  3. $f(x) = 0 ==> f = 0$
])

= Teilaufgabe c

Damit die Relation eine Anordnung liefert, müssen die Anordnungsaxiome gelten.

#bold[O1. Trichotometrie:] 

Für $g in W, f != 0$ gilt

Die Anzahl der Nullstellen einer rationalen Funktion ist endlich, da die Anzahl der Nullstellen eines Polynoms ebenfalls endlich ist. D.h. sei $x_l$ die letze Nullstelle, dann muss für alle $x > x_l$ gelten: $f(x) > 0 or f(x) < 0$. Damit ist entweder die erste oder die zweite Bedingung erfüllt. 

Für den Spezialfall, dass $f$ das Nullpolynom ist, ist der dritte Fall erfüllt.  

#bold[O2. Abgeschlossenheit zu $+$:] Nehme $f, g in W$, für die gilt $0 < f$ und $0 < g$.

Dann gilt $0 < f + g$. 

Wähle $x_0 := max(x_0_f, x_0_g)$, dann gilt $f(x) > 0 and g(x) > 0$. Daraus folgt $f(x) + g(x) > 0$. Also gilt für alle $x > x_0: f(x) + g(x) > 0$. Aus unserer Definition der Relation folgt $f + g > 0$. 

#bold[O3. Abgeschlossenheit zu $+$:] Nehme $f, g in W$, für die gilt $0 < f$ und $0 < g$.

Dann gilt $0 < f dot g$.

Wähle $x_0 := max(x_0_f, x_0_g)$, dann gilt $f(x) > 0 and g(x) >0$. Daraus folgt $f(x) dot g(x) > 0$. Also gilt für alle $x > x_0: f(x) dot g(x) > 0$. Aus unsere Definition der Relation folgt $f dot g > 0$.

= Teilaufgabe d

Wähle ein $f(x) = x$ und $g(x) = 1$, $f, g in W$. Es gilt 
$
f(x) > 0
$
Damit das archimedische Axiom gilt, muss gelten
$
f < g dot n
$
Also muss gelten: 
$
exists x_0 in RR: forall x > x_0: f(x) < g(x) dot n = 1 dot n = n
$
Sei $n$ also beliebig aber fest. Wähle dann $x = n + 1$. Dann gilt 
$
f(n+1) = n+1 > n = g(n+1) dot n
$
Mit diesem Gegenbeispiel, haben wir gezeigt, dass das Archimedische Axiom nicht immer gilt. Somit ist unser Körper nicht archimedisch angeordnet.
