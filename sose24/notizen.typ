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
