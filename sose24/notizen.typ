#let ar(arg) = $arrow(arg)$

= Konzeptionelle Selbstgespraeche

=== Die momentane Drehachse

Quasi die z-Achse bei der trivialen Rotation. 

=== H3

Das Skalarprodukt als ein Beispiel einer orthogonalen Transformation (fuer unsere Transformationsmatrix $A$ gilt $det A = plus.minus 1$ und $A dot A^T = 1$). Wenn wir zeigen, dass die Laenge und der Winkel fuer das Skalarprodukt invariant bleiben, wieso gilt das dann auch fuer alle orthogonalen Transformationen? Beweis durch Beispiel.

=== H4 a)

Was will der Fragesteller mit der Frage 'Wie transformiert x unter y' abfragen?. Dabei ist $x$ typischerweise eine vektorielle Groesse und $y$ eine Matrix. Hier, $x$ der Drehimpuls $L$ und $y$ ist die Matrix $S$ aus P6. Das 'transformieren' bezieht sich auf die Laenge und Richtung des Drehimpulses. Zu beachten ist lediglich, dass wir nicht faelschlicherweise $arrow(L)' = S dot arrow(L)$ sondern $arrow(L)' = arrow(x)' times arrow(p)'$ mit $arrow(x)' = S dot arrow(x)$ und $ar(p)' = m dot dot(ar(x))'$ betrachten. Sonst ist's nur rechnen.

=== H4 b)

Hier wird der Term auseinanderklamuesert und einige Identitaeten verwendet.
$
D_(i k) D_(i j) = delta_(k j) quad "und" quad epsilon_(i j k) A_(i m) A_(j n) A_(k o) = epsilon_(m n o) det(A) 
$
Insgesamt eine nicht einfache Rechenaufgabe.

=== H5

Ziel ist hier die Newtonsche Bewegungsgleichung aufzustellen. Dazu muessen wir einen Ausdruck fuer $dot.double(ar(x))$ finden.

Verwirrt hatten mich damals insbesondere die Basisvektoren in Zylinderkoordinaten.
$
&ar(e)_rho = &cos phi ar(e)_1 &+ sin phi ar(e)_2 \
&ar(e)_phi = - &sin phi ar(e)_1 &+ cos phi ar(e)_2 \
&ar(e)_z = &ar(e)_3
$
Den Ortsvektor zu einem zugehoerigen Punkt mit den Koordinaten $rho, phi$ und $z$ zu konstruieren ist kein problem. Einfach zu sehen ist die Beziehung
$
ar(x) = rho ar(e)_rho + z ar(e)_z
$

Wir muessen nur noch zwei mal ableiten.

== Diskussion eines rotierenden Bezugssystems

Als absoluten Bezugspunkt betrachten wir immer ein nicht rotierendes Koordinatensystem. Das rotierende Bezugssystem laesst sich durch seine Drehachse $ar(omega)$ charakterisieren. Eine gut vorstellbare Identitaet ist
$
dot(ar(e))_i (t) = ar(omega)(t) times ar(e)_i (t)
$
Fuer die Richtung eines Kreuzproduktes nutze die RECHTE-Hand-Regel.

Die Geschwindigkeit der Rotation ist durch den Betrag $abs(ar(omega)(t))$. Terminologisch ist zu beachten: $ar(omega)(t)$ heisst die #text(weight: "bold")[momentane Drehachse], $abs(ar(omega)(t))$ ist die #text(weight: "bold")[Winkelgeschwindigkeit] und $(ar(omega)(t))/abs(ar(omega)(t))$ ist die #text(weight: "bold")[Drehachse]. Zugegebenermassen ist die Unterscheidung von momentaner Drehachse und Drehachse etwas verwirrend. Die Drehachse wird hier haeufig zeitunabhaengig sein.

Im rotierenden Bezugssytem treten Scheinkraefte auf, etwa die Corioliskraft und die Zentrifugalkraft (aber auch die Eulerkraft). Charakteristisch fuer diese ist wohl, dass sie im unendlichen NICHT verschwinden (anders als richtige Kraefte zwischen zwei Koerpern).

=== P7

Es geht hier vor allem darum die Struktur der Newtonschen Bewegungsgleichung #text(fill: blue)[in einem beschleunigten Bezugssystem] zu verstehen.

==== a)

Wir setzen den Drehpunkt aus dem Ursprung mit $ar(x)' = ar(x) + ar(b)$. Der Drehpunkt ist der Punkt, um den das System rotiert.

Trvialerweise muss $ar(x)'$ in die gegebene Gleichung eingesetzt werden. Die Begruendung liefert Vorstellungskraft. Betrachte ein rotes und ein gruenes Koordinatensystem, verschoben um den Vektor $ar(b)$.

Jetzt erst begreife ich die verschiebung. $ar(b)$ ist voellig konstant. Laeuft die Zeit also, so rotiert unser verschobenes System eben nicht um den Urspruch, sondern wir betrachten zwei rotierende Systeme, die parallel zueinander in die gleiche Richtung und mit der gleichen Geschwindigkeit rotieren. Nennen wir unser System am Ursprung das gruene System und das um $ar(b)$ verschobene das rote System. Wir nutzen einfache Geometrie
$
ar(x)' = ar(x) - ar(b) quad "also" quad ar(x) = ar(x)' + ar(b)
$
und setzen dies in die Newtonsche Bewegungsgleichung ein und erhalten unser ergebnis.

Also Loesung durch Vorstellungskraft.

==== b)

Beachte, es existiert immer noch ein nicht rotierendes Bezugssystem das als 'absoluter Bezugspunkt' der zur Orientierung dient. Ohne ihn wuerde jedes Rotierende System ja still wirken.

Stelle dir vor, ein rotierendes System mit Ursprung im Mittelpunkt der Erde. Eine achse zeigt auf den Satelliten. Der Satellit ist geostationaer, zeigt die sich mit der Erde rotierende Achse dauerhaft auf den Satelliten. Stelle dir weitherhin vor, das System mit Ursprung im Satelliten zeigt mit einer Achse auf den Erdmittelpunkt, der Satellit guckt ja auf die Erde. Wir sehen, dass die Achsen der Erde und des Satelliten parallel zueinander sind.

Was ist $dot(ar(omega))$, offensichtlich die Aenderung der momentanen Drehachse. Der Satellit ist in dem auf dem Satelliten liegenden Bezugssystem offensichtlich stationaer. Es wirken in diesem System also kein Kaefte. Mir ist so als wenn dann auch gar kein Rotation stattfindet. Das System selbst rotiert ja, sichtbar wenn wir uns im nicht rotierenden System mit Ursprung im Mittelpunkt der Erde befinden.

Das der Satellit in einem sich (konstant!) rotierenden System stationaer ist liefert eben genau das die Aenderung der momentanen Drehachse des Systems des Satelliten aus der Sicht des nicht rotierenden Betrachters verschwindet! Damit vereinfacht sich die Newtonsche Bewegungsgleichung zu
$
0 = ar(F)_"ext" - m ar(omega) times (ar(omega) times ar(b))
$
Setzen wir fuer die externe Kraft die Gravitationskraft mit $ar(b)$ als Abstand ein, koennen wir nach den gesuchten Groessen umstellen.

==== c) 

Das der Drehvektor eines auf der Oberflaeche der Erde fixiertes Bezugssystems gegeben ist durch
$
ar(omega) = omega dot vec(- cos theta.alt, 0, sin theta.alt)
$
ueberlege man sich ueber Vorstellungskraft. Zusaetzlich ist es hilfreich eine Skizze anzufertigen.

Fuer die Drehrichtung benutze ebenfalls die RECHTE Handregel.

==== d)

Hierzu betrachtet man die allgemein bekannte Formel fuer die Corioliskraft.
$
ar(F)_"coriolis" = - 2 m ar(omega) times dot(ar(x))
$
Setze dann ein.

Die Corioliskraft erschliesse man sich durch das Experiment mit einer sich drehenden Scheibe und dem Ball der aus dem Zentrum nach aussen gerollt wird, sowie ausreichend Vorstellungskraft.

== Masse, Traege Masse und Gewicht

Stell dir vor du schwebst im All. In deiner Umgebung befinden sich keine Himmelskoerper. Vor dir schwebt eine Eisenkugel. Aus deiner Perspektive befinden ich die Kugel und du in Ruhe. Du stoesst die Kugel an.

=== P8

Stell dir eine sich entwickelnde Ellipsenbahn vor.

#text(weight: "bold")[Geschwindigkeitsvektor, Tangentialbeschleunigung, Normalbeschleunigung]

Ersteres erhalten wir durch Berechung der Ableitung des Ortsvektors und dessen Betrag $abs(dot(ar(x)))$. Zweiteres durch gleichen Prozedere mit der zweiten Ableitung. Letzteres 

== Diskussion der traegen und schweren Masse

Die traege Masse ist die Groesse, die einer Bewegungsaenderung entgegen wirkt. Die schwere Masse hingegen ist jene, die durch die Gravitation erzeugt wird. Die schwere Masse einer Eisenkugel fester Dimension ist also auf der Erde verschieden von der schweren Masse derselben Eisenkugel auf dem Mond. Die traege Masse sollte dann auch verschieden sein.

"Schwere und traege Masse sind erfahrungsgemaess gleich."

Eine Kugel mit Masse 1kg hat sowohl auf dem Mond als auch auf der Erde die Masse 1kg.

=== Zerlegung einer Bahnkurve, Bogenlaenge

Man stelle sich eine dreidimensionale Bahn vor. Ziel ist es, einen Ausdruck fuer $d s$ zu erhalten. Dazu betrachte zwei feste Punkte im Raum die auf der Bahn liegen. Offensichtlich ergibt sich der Ausdruck durch
$
(d s)/(d t) = sqrt(sum_(i = 1)^3 (d x_i)^2) \
==> d s = abs(ar(v)) d t
$
Integration liefert die Bogenlaenge
$
s_2 - s_1 = integral_(t_1)^(t_2) d s 
$
So laesst sich eine Beziehung zwischen Zeit und Weg aufstellen, die sich zumindest lokal auch umkehren laesst.

=== Definition des Normalenvektors

Betrachte die Definition des Normalenvektors
$
e_N = d/(d s) e_T dot cal(N)
$
Mit dem Normierungsfaktor $cal(N)$. Die Richtung ist also gegeben durch $d/(d s) e_T$. Wieso definiert man $e_N$ nicht durch $d/(d t) e_T$? 

Eine Moegliche erklaerung ist: Bei der Definition des Tangentenvektors hatte die Defintion mit $d/(d s) ar(x)$ den Vorteil, dass der resultierende Vektor auf 1 normiert ist. Fuer die Definition des Normalenvektors ist die Definition mit $d/(d s)$ aus notationstechnischen Gruenden sinnvoller. Der Vorteil der Normierung faellt hier jedoch weg.

=== Schmiegekreis

Stell dir ein Bild einer Kurve und den richtigen Tangential- und Normalenvektor vor. Der Normalenvektor zeigt in Richtung der Kruemmung, in Richtung der konvexen Seite. Die folgende Beziehung laesst sich so sehr leicht sehen
$
abs(e_N) = 1/R
$
Wobei $R$ der Radius des an dieser Stelle der Kurve erzeugten Schmiegekreises ist.

Man vergegenwaertige sich die Relation
$
d s = R d phi
$
Und das dies insbesondere im Spezialfall $d phi = 2 pi$ zum Umfang des Schmiegekreises fuehrt. $d phi$ ist jedoch eine infinitesimale Groesse.

--

Die Newtonsche Grundgleichung ist gegenueber Koordinatentransformationen nicht forminvariant. Das bedeuted umgangssprachlich, sie sehen nach einer Koordinatentransformation nicht aus wie vorher.

Das auch Zylinderkoordinaten Basisvektoren besitzen, die eine Orthonormalbasis bilden ist aus der Perspektive sinnvoll, dass die Newtonsche Grundgleichung eine Aussage ueber die Kraefte in die 3 Richtungen des Koordinatensystems trifft.

Trick um sich die kinetische Energie fuer beliebige Koordinaten herzuleiten. Es gilt 
$
T = m/2 v^2 quad "space" quad v = (d s)/(d t)
$
Es reicht also sich einen Ausdruck fuer das Wegelement $d s$ zu ueberlegen. Stelle dir dafuer eine Bahn im Raum und ihre dazugehoerigen Komponenten bei einer infinitesimalen Bewegung vor.

=== Rotation eines Vektorfelds

Die Rotation eines Vektorfelds ist definiert durch
$
"rot" ar(V) = ar(nabla) times ar(V)
$
Beispielsweise fuer konservative Kraefte gilt $"rot" ar(K) = ar(nabla) times ar(K) = (ar(nabla) times ar(nabla) ar(V) = 0$. Was ist die geometrische Bedeutung hinter dieser Identitaet?

Konservative Kraefte veranschaulicht man sich gedanklich ueber den Vergleich einer Seilbahn mit dem Wanderweg zur Spitze des Berges. Die verrichtete Arbeit ist unabhaengig von der Route die selbe.

=== Wegintegrale

Ein allgemeines Wegintegral wird wie folgt berechnet
$
integral_C ar(K) dot d ar(x)
$
wobei $C$ der Pfad ist.

Was ist die geometrische Bedeutung hinter dem Ergebnis des Wegintegrals? Ein Teilchen durchlaeuft den Pfad $C$ in einem Kraftfeld $ar(K)$. Nach allgemeinem Verstaendnis verrichtet das Teilchen dabei Arbeit. Nach meinem Verstaendnis sollte die Laenge des Pfades auch mit der Formel
$
integral_C d ar(x)
$
Zu berechnen sein.

Weiterhin kennen wir die allgemein bekannte Formel fuer die in einem System verrichte Arbeit: 
$
"Arbeit" = "Kraft" dot "Weg"
$
Fuer konservative Kraefte und einem geschlossenen (also periodischen) Pfad $C$ und einer ganzzahligen Vollendung dieses Pfades muesste dann $integral_C ar(K) d ar(x) = 0$ gelten.

--

Hier die hundertste Wiederholung der Lagrange-Funktion
$
L = T - V
$
und die Lagrange Bewegungsgleichung
$
d/(d t) ((diff L)/(diff dot(q)_k)) - (diff L)/(diff q_k) = 0
$
Irgendwie schwirrt mir der Begriff Euler-Gleichungen im Kopf herum. Ich kann in diesem Kontext dazu aber nichts finden.

Ich fand heraus, dass diese in meinem Kopf herumschwirrende Gleichung wohl nichts mit (den existierenden) Euler-Gleichungen zu tun hat, sondern im Kontext #text(style: "italic")[geschwindigkeitsabhaengiger Potentiale] vorkommen. Die Lagrangen Bewegungsgleichungen kann man naehmlich auch fuer diese Potentiale aufstellen. Die Details sind mir jedoch etwas wirr.

Aus einem Potential ableitbare Kraefte sind (genau?) dann konservativ, wenn das Potential NICHT von der Geschwindigkeit $dot(q)$ abhaengt.

==== P8

Hier ist sehr explizit nach dem Betrag der Geschwindigkeit, sowie der Tangential- und Normalbeschleunigung zu einem Zeitpunkt $t$ gefragt. Hier ist also nur die Frage, ob man die Formeln fuer diese Groessen kennt.

==== Golfen am Nordpol

Eine Anwendungsaufgabe: Wir befinden uns auf einer perfekt ebenen Flaeche am Nordpol und versuchen einen Golfball direkt in ein Loch zu spielen, welches sich auf dem Nordpol befindet. Die Corioliskraft greift an und der Golfball wird an dem Loch vorbeirollen (ungefaehr in einer Parabelbahn).

Die Newtonsche Grundgleichung fuer rotierende Bezugssysteme ist hier das richtige Werkzeug. Im Grunde brauchen wir Anfangsbedingung, ein Verstaendnis davon ungebrauchte Terme wegzustreichen und das noetige Geschick das Differentialgleichungssystem zu loesen.

==== Orbitalaufzug

Der Schluessel ist hier wie in der Aufgabe gefordert ein Kraeftegleichgewicht aufzustellen. Sprich einen Ausdruck fuer beide Kraefte aufstellen, hier die Gravitationskraft und die Zentrifugalkraft. 

Betrachtet man das ganze Seil, so heben sich diese beiden Kraefte gegenseitig auf. Damit ergibt die Rechnung Sinn, wir integrieren vom Anfang des Seils $r_E$ bis zum Ende (unbekannt $r_S$) ueber die wirkenden Kraefte $ d F_"tot"$ und fordern die Gleichheit mit 0, also ein Kraeftegleichgewicht.

==== Bewegungsgleichungen in allgemeinen Koordinaten

Du hast die Koordinatentransformationen gegeben, du hast die Formel 
$
Q_k = d/(d t) ( (diff T)/(diff dot(q)_k)) - (diff T)/(diff q_k)
$
sowie 
$
Q_k = sum_(j = 1)^3 (diff f_j)/(diff q_n) K_j
$
Berechne die $Q_k$ und dann die die rechte Seite. Um die $Q_k$ zu berechnen hilft es im Allgemeinen, die Basisvektoren des Koordinatensystems zu kennen (hoffentlich Polar-, Zylinder- oder Kugelkoordinaten).


