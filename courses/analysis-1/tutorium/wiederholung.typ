#import "../utils.typ": page_header, arccot

#set document(title: "Tutorium Analysis I", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#set list(marker: [--])
#let where(content) = [#sym.space.nobreak #box(width: 1fr, repeat([ ])) #sym.space.nobreak #text(fill: rgb(98, 123, 163))[(#content)]]
#let section(content) = align(center, text(weight: "bold")[#content])

#page_header("Tutorium Analysis I", "Konrad Rösler")

#section("Woche 1")
#align(center, text(size: 20pt)[$XX$])

#section("Woche 2")

- Menge der Natürlichen Zahlen $NN$
- Addition, Multiplikation auf $NN$
- Menge der ganzen Zahlen $ZZ$
- Addition, Multiplikation auf $ZZ$
- Menge der rationalen Zahlen $QQ$ 
- Addition, Multiplikation auf $QQ$
- $(QQ, +, dot)$ ist ein Körper
- $x^2 = 2$ hat für $QQ$ keine Lösung ($sqrt(2)$ ist irrational)
- Menge der reellen Zahlen $RR$
- Menge der reellen Zahlen $CC$
- Gaußsche Summenformel (konstruktiver und induktiver Beweis)
- Summenzeichen
- Summe der ersten Quadratzahlen 
- Produktzeichen
- Fakultät $n!$
- kombinatorische Interpretation von $n!$
- Binomialkoeffizient $binom(n, k)$ für $n in NN$ und $k in ZZ$
- Eigenschaften von $binom(n, k)$
- kombinatorische Interpretation von $binom(n, k)$
- Binomialsatz 
- Pascalsches Dreieck
- geometrische Summe 
- Mengen: Mächtigkeit, Potenzmenge, Mengenoprationen, Venn Diagramme 
- Russelsche Antinomie 
- Disjunktheit zweier Mengen $A$ und $B$
- Komplement $A^complement$ von Menge $A$ in der Obermenge $X$
- Körperaxiome eines Körpers $(K, +, dot, 0, 1)$ 
- Folgerungen aus den Körperaxiomen
- Subtraktion und Division im Körper
- allgemeines Assoziativgesetz
- allgemeines Kommutativgesetz
- allgemeines Distributivgesetz
- Potenzen $x^k$ mit Basis $x in K$ und Exponent $k in ZZ$
- Beispiele für Körper, $QQ, RR, FF_2$

#section("Woche 3")

- Binomialkoeffizient mit rellen oberen Eintrag #where[Übungsblatt 1/2]
- Potenzgesetze mit ganzzahligen Exponenten #where[3.14]
- Anordnungsaxiome angeordneter Körper #where[4.1, 4.2]
- Vergleichszeichen und Ketten von Vergleichszeichen #where[4.4, 4.5]
- Rechenregeln in angeordeten Körpern #where[4.6]
- Verknüpfungen $max$ und $min$ #where[4.7]
- Absolutbetrag $abs(x)$ #where[4.8]
- Eigenschaften des Absolutbetrags z.B. Dreieckungleichung #where[4.9, 4.10]
- angeordnete Körper haben Charakteristik #where[4.11]
- archimedisches Axiom, archimedisch angeordneter Körper #where[4.12]
- Satz von Eudoxos #where[4.13]
- Bernoullische Ungleichung #where[4.14]
- Folge mit Werten in einer Menge #where[5.1, 5.2]
- Konvergez/Divergenz einer Folge in einem archimedisch angeordneten Körper (Grenzwert, Limes, Nullfolge) #where[5.3]
- Beschränktheit einer Folge in einem archimedisch angeordneten Körper (Beschränktheit nach oben/unten) #where[5.4]
- konvergente Folgen sind beschränkt #where[5.5]
- Grenzwerte konvergente Folgen sind eindeutig #where[5.7]
- Rechenregeln für konvergente Folgen ($+$, $dot$, Linearkombinationen, $\/$, $<, >, =$) #where[5.8-5.12]

#section("Woche 4")

- rekursive Folgen #where[2.Übungsblatt]
- unendliche Reihe (Glieder, Partialsummen) in archimedisch angeordneten Körpern #where[6.1]
- Teleskopsumme 
- Konvergenz der Reihe $sum_(n = 1)^oo 1/(n(n+1))$ #where[6.3]
- unendliche geometrische Reihe (Konvergenzkriterium) #where[6.4]
- Linearkombination konvergenzer Reihen #where[6.5]
- Bestimmte Divergenz gegen $plus.minus oo$ für eine Reihe in $RR$ #where[6.8]
- Reziproke einer bestimmt divergenten Folge ist eine Nullfolge #where[6.10]
- Rechenregeln mit bestimmt divergenten Folgen #where[6.11]
- Cauchy-Folge in einem archimedisch angeordneten Körper #where[7.1]
- Partialbruchzerlegung #where[Präsenzübung 4, 2 d)]

#section("Woche 5")

- Cauchyfolgenkriterium #where[3.Übungsblatt, 2 a)]
- konvergente Folgen sind Cauchy-Folgen #where[7.2]
- Vollständigkeit eines angeordneten Körpers #where[7.3]
- $RR$ ist der (bis auf Isomorphie) einzige vollständig angeordnete Körper #where[7.4]
- abgeschlossenes Intervall $[a, b]$ #where[7.5]
- Intervallschachtelungsprinzip #where[7.6]
- b-adischer Bruch #where[7.8]
- b-adische Brüche konvergieren immer #where[7.9]
- für jedes $b in NN_(>= 2)$ ist jede reelle Zahl der Grenzwert eines b-adischen Bruchs #where[7.10]
- Teilfolge einer Fogle #where[8.1]
- Eine Teilfolge einer konvergenten/bestimmt divergenten Folge ist auch konvergent/bestimmt divergent mit dem selben Grenzwert #where[8.2]
- Häufungspunkt einer Folge #where[8.3]
- Satz von Bolzano-Weierstraß in $RR$ #where[8.5]
- monotone Folgen in $RR$ #where[8.6]
- Existenz und Eindeutigkeit der k-ten Wurzel einer nichtnegativen Zahl als nichtnegative Lösung einer Gleicung #where[8.8, 8.9, 8.10]
- Divergenz der harmonischen Reihe #where[Präsenzübung 5, 2 a)]
- beschränkte relle Folgen mit genau einem Häufungspunkt sind konvergent (gegen den Häufungspunkt) #where[Präsenzübung 5, 3]
- jede reelle Folge besitzt eine monotone Teilfolge #where[Präsenzübung 5, 4]

#section("Woche 6")

- $lim_(n -> oo) root(n, n) = 1$ #where[4.Übungsblatt, 1 d)]
- Cauchyfolgenkriterium #where[4.Übungsblatt, 2 a)]
- Wahrheitstafel #where[Z2.1]
- Beweisprinzip der Kontraposition #where[Z2.3]
- Faser über ein Element der Zielmenge für eine Abbildung $(f^(-1){y_0})$ #where[Z3.3]
- Graph einer Abbildung #where[Z3.4]
- leere Abbildungen #where[Z3.9]
- Dirichletsches Schubfachprinzip #where[Z3.10]

#section("Woche 7")

- Satz von Cantor-Bernstein-Schröder #where[5.Übungsblatt, 4]
- Cauchy-Kriterium für Reihen #where[9.1]
- Nullfolgenkriterim #where[9.2]
- Monotoniekriterium #where[9.3]
- harmonische Reihe/Zahlen/Folge #where[9.4]
- Divergenz der harmonischen Reihe #where[9.4]
- alternierende Reihe #where[9.5]
- Leibnitz-Kriterium für alternierende Reihen #where[9.5]
- Konvergenz der alternierenden harmonischen Reihe #where[9.6]
- absolute/bedingte Konvergenz einer Reihe #where[9.7]
- absolute Konvergenz $==>$ Konvergenz #where[9.8]
- Majorantenkriterium für Reihen #where[9.9]
- Minorantenkriterium für Reihen #where[Präsenzübung 7, 1]
- Konvergenz der verallgemeinerten harmonischen Reihe #where[9.10]
- Quotientenkriterium #where[9.11]
- Umordnung einer Reihe #where[9.14]
- Umordnungssatz für Reihen #where[9.15]
- Riemannscher Umordnungssatz #where[9.16]

#section("Woche 8")

- Exponentialreihe ($exp(x)$) #where[10.1]
- Konvergenz der Exponentialreihe #where[10.2]
- Eulersche Zahl $e$ #where[10.3]
- Abschätzung der Restglieder der Exponentialreihen #where[10.4]
- Cauchy-Produkt zweier Reihen #where[10.5]
- Satz von Mertens #where[10.7]
- Satz von Abel #where[10.9]
- Cauchy-Produkt zweier absolut konvergenter Reihen ist auch absolut konvergent #where[10.10]
- Funktionalgleichung der Exponentialreihen #where[10.11]
- Rechenregeln für die Exonentialfunktion #where[10.12]
- Linearkombination absolut konvergenter Reihen ist auch absolut konvergent #where[10.13]
- Reihen für sinus/cosinus Hyperbolicus ($cosh(x), sinh(x)$) #where[10.14]
- absolute Konvergenz von $cosh(x)$ und $sinh(x)$, $forall x in RR$ + Gleichung mit $exp, sinh(x), cosh(x)$
- Binomialreihen $B_a (x)$ #where[6.Übungsblatt, 2 a)]
- Funktionalgleichung der Binomialreihe #where[6.Übungsblatt, 2 b)]
- Rechenregeln mit $sinh(x)$ und $cosh(x)$ #where[6.Übungsblatt, 3]
- Intervalle (abgeschlossen, offen, halboffen, beschränkt, uneigentlich) #where[11.1]
- $epsilon$-Umgebung einer reellen Zahl $U_epsilon (a)$ #where[11.2]
- Berührpunkte, Häufungspunkte einer Teilmenge von $RR$ #where[11.2]
- alternative Charakterisierung von Berühr-/Häufungspunkten #where[11.4]
- Beschränktheit von Teilmengen von $RR$
- Supremum/Infimum einer Teilmenge von $RR$ ($sup A$, $inf A$) #where[11.6]
- Supremumsaxiom #where[11.7]
- Minimum/Maximum einer Teilmenge von $RR$ #where[11.9]
- limes spuperior, limes inferior einer reellen Folge ($lim_(n -> oo) sup a_n, lim_(n -> oo) inf a_n$) #where[11.11]
- reelle Funktion $f: D -> RR$ #where[12.1]
- Konstruktion mit reellen Funktionen (Komposition, Linearkombination, $dot$, $div$) #where[12.3, 12.4, 12.5]
- rechtsseitiger/linksseitiger Grenzwert einer Funktion einer Stelle/im Unendlichen #where[12.6]

#section("Woche 9")

- Stetigkeit einer reellen Funktion (bei einer Stelle/auf einer Teilmenge des Definitionsbereichs) #where[13.1]
- $exp$ ist stetig #where[13.3]
- Konstruktion mit stetigen Funktionen liefern wieder stetige Funktionen #where[13.4, 13.6, 13.7]
- Polynomfunktion, rationale Funktion, $cosh$, $sinh$ sind stetig #where[13.8]
- Zwischenwertsatz #where[13.9, 13.10]
- Bild eines Intervalls unter einer stetigen Funktion ist auch ein Intervall #where[13.11]
- Beschränktheit einer reellen Funktion #where[13.12]
- Satz über die Annahme von Maximum und Minimum (auch "Satz von Weierstraß") #where[13.13]
- $epsilon$-$delta$-Kriterium für stetigkeit einer reellen Funktion bei einer Stelle #where[13.15]
- Prinzip des "Wegbeschränkens" einer Funktion von einem Wert #where[13.16]
- gleichmäßige Stetigkeit einer reellen Funktion #where[13.17]
- (auch "Satz von Heine") eine auf einem abgeschlossenen Intervall definierte stetige Funktion ist gleichmäßig stetig #where[13.19]
- Unstetigkeit der Dirichlet Funktion (bei jeder Stelle) #where[13.20]
- hinreichendes Kriterium für Existenz von Nullstellen reeller Polynomfunktionen #where[Präsenzübung 8, 3]

#section("Woche 10")

- Zusammenhang zwischen Stetigkeit, Injektivität und Monotonie #where[7.Übungsblatt, 3]
- (streng) monotone Fuktionen #where[14.1]
- Bedingung für Existens, Stetigkeit und Monotonie der Umkehrfunktion #where[14.2]
- Definition und Eigenschaften der Wurzelfunktion #where[14.3]
- Definition und Eigenschaften des natürlichen Logarithmus #where[14.4]
- Exponentialfunktion zu einer positiven Basis $a$ ($exp_a$) #where[14.5]
- Eigenschaften und Rechenregeln für $exp_a$ #where[14.6, 14.7]
- Potenzfunktion zu einem reellen Exponenten #where[14.10]
- Areafunktionen #where[Präsenzübung 9, 3]
- Reihenkonvergenzkriterium mit Logarithmus #where[9.Übungsblatt, 1]
- Lipschitzstetigkeit #where[9.Übungsblatt, 4]
- Division mit Rest in $ZZ$ #where[Z4.8]
- Gleichmächtikeit zweier Mengen #where[Z4.10]
- (Über-)Abzählbarkeit einer Menge #where[Z4.11]
- $ZZ$ ist abzählbar unendlich #where[Z4.12]
- $QQ$ ist abzählbar unendlich #where[Z5.4]
- (rechtsseitiges) Ideal eines Rings #where[Z6.5]
- reelle Zahlen als Äquivalenzklassen rationaler Cauchy-Folgen #where[Z6.9]
- $RR$ ist ein archimedisch angeordneter Körper #where[Z6.12]
- $QQ$ liegt dicht in $RR$ #where[Z6.14]
- $RR$ ist vollständig #where[Z6.15]
- $RR$ ist überabzählbar #where[Z6.16]
- Körper der komplexen Zahlen #where[15.1, 15.2]
- komplexe Konjugation einer komplexen Zahl und einfache Rechenregeln/Eigenschaften #where[15.5]
- Absolutbetrag einer komplexen Zahl und einfache Rechenregeln/Eigenschaften #where[15.7]
- $M$ ist abzählbar gdw $M = emptyset triangle exists NN arrow.twohead M$ gdw $exists M arrow.r.hook NN$ #where[Präsenzübung 10, 1]
- Ideale sind Unterringe #where[Präsenzübung 10, 1]
- Bsp einer Folge mit überabzählbar (genau $abs(RR)$-viele) Häufungspunkten #where[Präsenzübung 10, 2]

#section("Woche 11")

- Produkt endlich vieler abzählbarer Mengen ist wieder abzählbar #where[9.Aufgabenblatt, 1 a)]
- Vereinigung endlich vieler abzählbarer Mengen ist wieder abzählbar #where[9.Aufgabenblatt, 1 b)]
- Parallelogrammgleichung #where[9.Aufgabenblatt, 2 a)]
- einfache Fakten über komplexe Zahlen #where[9.Aufgabenblatt, 2 b-d]
- Konvergenz einer Folge in $CC$ ($lim_(n -> oo) z_n = z$) #where[15.9]
- eine komplexe Folge ist cauchy/konvergent gdw. die Folgen der Real- und Imaginärteile cauchy/konvergent sind #where[15.10, 15.11]
- Cauchy-Folgen in $CC$ #where[15.12]
- Vollständigkeit in $CC$ #where[15.14]
- Rechenregeln mit Grenzwerten komplexer Folgen (konjugierte, Summe, Produkt, Quotient) #where[15.11, 15.15, 15.16]
- (absolute) Konvergez komplexer Reihen (+ Gültigkeit des Majoranten- und Quotientenkriteriums) #where[15.17]
- komplexe Exponentialfunktion und einfache Eigenschaften #where[15.18, 15.19, 15.20]
- Stetigkeit komplexer Funktionen #where[15.20]
- Stetigkeit der komplexen Exponentialfunktion #where[15.21]
- Definition und Stetigkeit des komplexen cosinus und sinus #where[15.22]
- Eulersche Formel #where[15.23]
- Definition und Stetigkeit des komplexen cosinus Hyperbolicus und sinus Hyperbolicus #where[15.24]
- Gleichungen mit $exp, cos, sin, cosh, sinh$ (z.B. trigonometrische Pythagoras, Additionstheoreme erster Art, ...) #where[15.25, 15.26, 15.27]
- Reihendarstellung für $cos, sin$ #where[15.28]
- Restgliederabschätzung (für komplexe $sin, cos$) #where[15.29]
- $lim_(z -> 0) sin(z)/z = 1$ #where[15.30]
- Rechenregeln für $exp, sin, cos, pi$ (z.B. eulersche Identität, Periodizität von $cos, sin$) #where[15.31, 15.35, 15.36]
- geometrische Interpretation von $e^(i x)$ für $x in RR$ #where[15.32]
- Kreiszahl $pi$ #where[15.34]
- Nullstellen von $cos$ und $sin$ #where[15.37]
- graphische Veranschaulichung (im Reellen) von $cos, sin, tan, cot, tanh, coth, arccos, arcsin, arctan, arccot$ #where[15.38, 15.40, 15.41, 15.44]
- tangens und cotangens #where[15.40]
- tangens Hyperbolicus / cotanges Hyperbolicus #where[15.41]
- secans, cosecans, secans Hyperbolicus, cosecans Hyperbolicus #where[15.42]
- (Hauptzweige von) Arkussinus / Arkuscosinus / Arkustagens / Arcuskotangens #where[15.44]
- Polardarstellung einer komplexen Zahl $(r e^(i phi)$, Argument) #where[15.47]
- geometrische Interpretation der Multiplikation in $CC$ #where[15.48]
- explizite Angabe der $n$-ten Einheitswurzel #where[15.49]

#section("Woche 12")

- obere Halebene $HH$ #where[10.Aufgabenblatt, 4]
- Inversion an der Einheitskreislinie #where[10.Aufgabenblatt, 5 b]
- Differenzierbarkeit einer reellwertigen Funktion (in einem Punkt/in einer Menge) #where[16.1]
- Ableitung an einem Punkt als $f'(x_0)$ #where[16.1]
- Ableitung wichtiger Funktionen #where[16.3, 16.8, 16.10, 16.12] 
- $abs$ ist nicht dbar in $0$ #where[16.3]
- Differenzierbarkeit einer Funktion an einem Punkt von links/rechts ($f_(-)'(x), f_(+)'(x)$) #where[16.4]
- Charakterisierung der Differenzierbarkeit als affin-lineare Approximierbarkeit #where[16.5]
- dbar in einem Punkt $==>$ stetig in dem Punkt (-> dbare Funktionen sind stetig) #where[16.6]
- Rechenregeln mit Ableitungen (Linearkombination, Produkt, Quotient, Komposition ("Kettenregel"), Umkehrfunktion) #where[16.7, 16.9, 16.11]
- Differenzierbarkeit komplexwertiger Funktionen in einem Punkt #where[16.10]
- alternative Grenzwertdarsetllung von $exp(x)$ #where[16.13]
- höhere Ableitungen und (mehrfache) stetige Differenzierbarkeit ($f^((k)) (x_0)$) #where[16.14]
- weitere wichtige Werte trigonometrische Funktionen #where[Präsenzübung 12, 2]

#section("Woche 13")

- alternative Ausdrücke für Areafunktionen #where[Aufgabenblatt 11, Aufgabe 3]
- (striktes) lokales Extremum (Maximum, Minimum) #where[17.1]
- notewendige Bedingung für lokales Extremum #where[17.2]
- Satz von Rolle #where[17.4]
- Mittelwertsatz der Differentialrechnung #where[17.5]
- hinreichende Bedinung für Konstantheit einer Funktion #where[17.6]
- Lösungen einfacher linearer gewöhnlicher Differentialgleichungen #where[17.7]
- Regeln von de L'Hospital #where[17.9]
- Zusammenhang zwischen Monotonie und Vorzeichen der Ableitung #where[17.11]
- hinreichende Bedinung für lokales Extremum #where[17.12]

#section("Woche 14")

- Mittelwortsatz als Hilfsmittel (für Abschätzungen) #where[Aufgabenblatt 12, Aufgabe 4]
- Unterteilung eines Intervalls $[a, b]$ mit $a < b$ #where[18.1]
- Treppenfunktionen #where[18.1, 18.2]
- $cal(T)_(a, b)$ ist ein Untervektorraum des $RR$-Vektorraums $"Abb"([a, b], RR)$ #where[18.2]
- Integration über eine Treppenfunktion #where[18.3]
- Halbordnung (von Funktionen $[a, b] -> RR$) #where[18.5, 18.6]
- Ober- und Unterintegral eine beschränkten Funktion $[a, b] -> RR$ #where[18.8]
- Riemann-Integrierbarkeit einer Funktion $[a, b] -> RR$ + Riemann-Integral #where[18.9]
- Riemann-Integrierbarkeit einer Treppenfunktion + Nicht-Riemann-Integrierbarkeit der Dirichlet-Funktion #where[18.10]
- Charakterisierung der Riemann-Integrierbarkeit über einschließende Treppenfunktionen (ein ähnlicher Satz wird auch "Riemannsches Integrierbarkeitskriterium" genannt) #where[18.11]
- Stetigkeit impliziert Riemann-Intergrierbarkeit #where[18.12]
- Stützstellen für eine Unterteilung, Riemann-Summe bzgl. einer Unterteilung mit Stützstellen, Feinheit einer Unterteilung #where[18.13]
- Das Integral einer Riemann-integrierbaren Funktion ist der Grenzwert jeder Folge von Riemann-Summen, derenFeinheiten (deren zugrundeliegender Unterteilungen) eine Nullfolge sind #where[18.14]
- Monotonie impliziert Riemann-integrierbarkeit #where[18.16]
- $R([a, b], RR) := {f in "Abb"([a, b], RR) : f "Riemann-integrierbar"}$ ist ein Untervektorraum von $"Abb"([a, b], RR)$ und $integral_a^b d x: R([a, b], RR) -> RR$ ist ein monotones lineares Funktional #where[18.17]
- Positiv- und Negativteil einer Funktion $RR supset -> RR (f_+, f_-)$ #where[18.18]
- $f = f_+ - f_- "und" abs(f) = f_+ + f_-$
- Riemann-Integrierbarkeit und Konstruktion mit Funktionen ($f_+, f_-, abs(f)^p$ für $p in [1, oo[$, $f g$) #where[18.19]
- Mittelwertsatz der Integralrechnung + (bzgl. einer nichtnegartiven, integrierbaren Funktion gewichteter) Mittelwert einer integrierbaren Funktion #where[18.20]
- Zusammenhang zwischen Riemann-Integrierbarkeit (und Integralwert) und Teilintervallen #where[18.21]
- Definition von $integral_a^b d x f(x) "und" integral_b^a$ für $f in R([a, b], RR)$ und Verschärfung von 18.21 #where[18.22, 18.23]
- Bsp. Riemann-Integrierbarkeit der "modifizierten Dirichlet-Funktion" #where[Präsenzübung 14, 2]
- Definitheit der Integralnorm $f arrow.bar integral_a^b d x f(x)$ auf $C([a, b], RR)$ #where[Präsenzübung 14, 3]

#section[Woche 15]

- Komposition Riemann-Integrierbarer Funktionen nicht unbedingt Riemann-integrierbar #where[Aufgabenblatt 13, Aufgabe 3]
- Existenz (mit expliziter Angabe) einer Stammfuntion für eine auf einem Intervall definierte stetige Funktion (unbestimmtes Integral) #where[19.1]
- Stammfunktion einer (auf einem Intervall definierten) Funktion #where[19.2]
- Stammfunktionen unterscheiden sich um eine Konstante #where[19.3]
- Fundamentalsatz der Differential- und Integralrechnung #where[19.4]
- kleine Integraltafel #where[19.5, 19.7, 19.10] 
- Substitutionsregel #where[19.6]
- Partialbruchzerlegung #where[19.8]]
- partielle Integration #where[19.9]
- Stammfunktionen ungerader Funktionen sind gerade, gerade Funktionen haben eine ungerade Stammfunktion, Integrale (un-)gerader Funktionen #where[Präsenzblatt 15, Aufgabe 2]
