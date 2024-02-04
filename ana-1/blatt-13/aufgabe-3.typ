#import "../utils.typ": page_header, circ

#set document(title: "Übung 13, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 13, Aufgabe 3", "Konrad Rösler")

Sei $f$ definiert durch
$
f: [0, 1] -> [0, 1], space x arrow.bar cases(0"," x = 0, 1"," x != 0)
$
Diese Funktion ist Riemann-Integrierbar. 

Beweis:

Die definierte Funktion ist eine Treppenfunktion, denn sie ist im Intervall $]0, 1[$ konstant, denn $forall x in ]0, 1[: x != 0 ==> f(x) = 1$.

Weiterhin ist die Verknüpfung $f circ g$ die Dirichlet-Funktion und somit nicht Riemann-Integrierbar.
