#import "utils.typ": *

#set text(font:"New Computer Modern Math", size: 12pt)
#set heading(numbering: "1.1.")
#show heading.where(level: 1): it => {
  set text(size: 20pt)
  it 
}
#set page(numbering: "1")
#set par(justify: true)
#set math.equation(numbering: "(1)")

#align(center, text(size: 28pt)[Protokoll])
#align(center, text(size: 14pt)[Konrad Rösler]) #text(size: 20pt)[Abstract]

#text(size: 20pt)[Inhaltsverzeichnis]

#outline(title: none)

= Einleitung

= Theorie

Ein Fadenpendel besteht aus einem Objekt, welches an einem Faden hängt, der an einem Aufhängepunkt befestigt ist. Das Modell des mathematischen Pendels geht von einem Massepunkt als Objekt, einem masselosen unelastischen Faden an einem reibungslosen Aufhängepunkt aus. Dann lässt sich aus den angreifenden Kräften mithilfe der Kleinwinkelnäherung eine Gleichung für die Periodendauer des Pendel herleiten.

#figure(
  image("bilder/konzeptskizze.png", width: 50%),
  caption: [Schematische Darstellung eines Fadenpendels mit Länge $l$, Auslenkung $phi$ und der Punktmasse $m$, auf welche die im Text beschriebenen Kräfte $F_i$ wirken#footnote[F0 - Fadenpendel als Heimversuch, Dr. Kohlberger]],
  supplement: "Abbildung",
) <fadenpendel>

Wir betrachten die senkrechte Komponente der auf den Massepunkt wirkenden Gravitationskraft sowie eine in der Newtonschen Mechanik geltene Gleichung 
$
F_t = -m dot g dot sin phi wide wide -F_t = F_"Beschl" = m dot dot.double(s)
$
und erhalten die Gleichung
$
dot.double(s) = - g dot sin phi
$
Weiterhin nutzen wir die Beziehung zwischen dem Auslenkungswinkel $phi$ und dem Bahnkurvenparameter $s$ und erhalten
$
dot.double(s) = l dot dot.double(phi)
$
Daraus resultiert die Bewegungsgleichung 
$
l dot dot.double(phi) + g dot sin(phi) = 0
$
Um die Bewegungsgleichung zu vereinfachen nutzen wir die Kleinwinkelnäherung, für kleine Winkel $phi$ gilt $phi approx sin(phi)$. Die Gleichung vereinfacht sich dann zu
$
l dot dot.double(phi) + g dot phi = 0
$
Folglich gilt diese Gleichung nur noch für kleine Auslenkungswinkel $phi$. Für die Lösung dieser gewöhnlichen homogenen Differntialgleichung 2. Ordnung kann z.B. der $e$-Ansatz gewählt werden. Man erhält die Lösung 
$
phi(t) = phi_0 dot sin(omega t + psi) wide "mit" wide omega = sqrt(g/l)
$
Schließlich erhält man eine für diesen Versuch sehr zentrale Gleichung:
$
T = (2 pi)/omega = 2 pi dot sqrt(l/g)
$

Indem wir die Periodendauer und Länge des mathematischen Fadenpendels mit geeigneten Messinstrumenten und einem geeigneten Versuchsaufbau messen, können wir über Gleichung 7 einen Schätzwert für die Gravitationskonstante $g$ bestimmen. Der dazu verwendete Versuchsaufbau wird in folgendem Abschnitt diskutiert.

= Versuchsaufbau und Durchführung

Um Messwerte zu erhalten, die sich für die Berechnung der Gravitationskonstante eignen, müssen wir einen Versuchsaufbau entwickeln, der den gemachten Approximationen des mathematischen Pendels gerecht wird.

== Versuchsaufbau

Der Versuchsaufbau besteht aus einem Faden an dem eine zu teilen mit Wasser gefüllte 0.5 Liter Wasserflasche hängt. Der Faden ist an einer horizontalen Stange aufgehangen.

#figure(grid(columns: 2, row-gutter: 2mm, column-gutter: 1mm,
  image("bilder/skizze.jpeg"), image("bilder/aufbau.jpeg", width: 80%), 
  "Teilabbildung a) schematische Abbildung des Versuchsaufbaus", "Teilabbildung b) Foto des Versuchsaufbaus"),
  caption: "Zwei Abbildungen des Versuchsaufbaus in denen jeweils das Gewicht an einem Faden hängt, welcher an einer horizontalen Stange befestigt ist",
)

Die Länge des Pendels wird mithilfe eines Zollstocks gemessen. Die Periodendauer mithilfe einer Stoppuhr und die Winkel unter Verwendung eines Geodreiecks.

Wir definieren die gesamte Pendellänge als 
$
l_"ges" = l_"Faden" + l_0
$
Dabei ist $l_0$ die zustätzliche Entfernung vom Ende des Fadens zum Schwerpunkt des schwingenden Objekts. Diese Länge $l_0$ wird geschätzt:
$
l_0 = (l_(0, "schätz") plus.minus Delta l_(0, "schätz")) = 15"cm" plus.minus 1"cm" 
$
Eine weitere Unsicherheit sind die systematischen Unsicherheiten in der Zeit- und Längenmessung. 

Mit einem messfähigen Versuchsaufbau gilt es nun die Messung konsistent und genau zu halten. Dies wird im nächsten Abschnitt diskutiert.

== Versuchsdurchführung 

Da die Durchführung nicht vollständig automatisiert ist, muss darauf geachtet werden, dass in jeder Messreihe die gleichen Messvorgänge durchlaufen werden. Um das Pendel mit der richtigen Auslenkung in Schwingung zu versetzten wird das Pendel in die richtige Position gesetzt und anschließend der Winkel mit dem Geodreieck validiert. Weiterhin werden die Zeiten bei jeder Messreihe im Nullpunkt gemessen.

Aufgrund der direkten Abhängigkeit zwischen der Gravitationskonstante $g$ und der Periodendauere $T$ sowie der Pendellänge $l_"ges"$, ist es essentiell diese beiden Größen möglichst genau zu bestimmen, um infolgedessen einen möglichst genauen Wert für die Gravitationskonstante zu erhalten.

= Experimentelle Bestimmung der Periodendauer

Die Rohdaten werden unter Verwendung der Stoppuhr eines Mobiltelefons freiäugig gemessen. Dabei wird der Nulldurchgang mit einem geeigneten Gegenstand gekennzeichnet. Das Pendel wird zuerst in Schwingung versetzt und anschließend gemessen.

== Mittelwert und statistische Messunsicherheit von $T$ 

Bei der Messung der Periodendauer treten Messunsicherheiten auf. Diese können für genug Messungen der Periodendauer statistisch ausgewertet werden. Daher ist es sinnvoll, $n >= 6$ Messungen durchzuführen.

= Auswertung

= Fazit

= Anhang

#figure(

)
