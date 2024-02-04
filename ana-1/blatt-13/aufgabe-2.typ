#import "../utils.typ": page_header, circ

#set document(title: "Übung 13, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 14, Aufgabe 2", "Konrad Rösler")

$g circ f$ ist eine Treppenfunktion, wenn gilt:
1. $g circ f$ besitzt eine Unterteilung mit Stützstellen: $a = x_0 < x_1 < ... < x_n = b$
2. $g circ f$ ist konstant auf $]x_(k -1), x_k [$ $forall k in {1, ..., n}$

$f$ ist eine Treppenfunktion mit einer Unterteilung $a = x_0 < x_1 < ... < x_n = b$ und konstanten Intervallen zwischen den Stützstellen $c_k$. Übernehme diese Unterteilung auch für die Funktion $g circ f$. Dann gilt für jedes $x in ]x_(k - 1), x_k [: g(f(x)) = g(c_k)$.

