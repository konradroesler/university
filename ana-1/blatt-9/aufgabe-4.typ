#import "../utils.typ": italic, bold, bolditalic 

#set document(title: "Übung 9, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

= Teilaufgabe a

Bezeichne den Körper der rationalen Funktionen als $K := (W, +, dot)$ und definiere $M$ als Menge aller Funktionen $f: RR -> RR, x arrow.bar f(x) := p(x) / q(x) "mit" p, q in P[x]$.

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

Definiere den Grad einer rationalen Funktion $f in W$ als die Differenz der Grade der Polynome $p, q in P[x]$ dessen Quotient $p/q$ die rationale Funktion $f$ bildet.

Definiere die Relationen 

$
< space.thin &:= {(f, g) in W times W | ("Grad" f < "Grad" g) or ("Grad" f = "Grad" g and lim f < lim g)} \
= space.thin &:= {(f, g) in W times W | "Grad" f = "Grad" g and lim f = lim g } \
> space.thin &:= {(f, g) in W times W | ("Grad" f > "Grad" g) or ("Grad" f = "Grad" g and lim f > lim g)}
$

= Teilaufgabe c

Damit die Relation eine Anordnung liefert, müssen die Anordnungsaxiome gelten.

#bold[O1. Trichotometrie:] $forall f, g in W: (f, g) in < or (f, g) in = or (f, g) in >$

Angenommen $(f, g) in.not < and (f, g) in.not =$ 

$==> "Grad" f >= "Grad" g and lim f >= lim g and exists x in RR: f(x) != g(x) ==> $
