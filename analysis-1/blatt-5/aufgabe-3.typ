#set document(title: "Blatt 5, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it 
  v(8pt)
}

#align(center, text("Übung 5, Aufgabe 3", size: 22pt))
#align(center, text("Konrad Rösler", size: 17pt))
#align(center, text(datetime.today().display("[day]. [month repr:long] [year]"), size: 17pt))

= Aufgabe a 
Aus der Vorlesung kennen wir die Definiton der Bijektivität für eine Abbildung $f$:
#align(center, $f text("bijektiv") <==> forall y in Y: exists! space x in X: y = f(x)$)
Das für jedes Element der Zielmenge genau ein Element des Definitionsbereichs existiert, kann auch mithilfe der Urbildmenge von diesem Element definiert werden. Eine Abbildung ist auch dann bijektiv, wenn gilt:
#align(center, $f text("bijektiv") <==> forall y in Y: abs(f^(-1)({y})) = 1$)
Jede Urbildmenge muss außerdem einzigartig sein, damit die Abbildung wohldefiniert ist, also kein $x in X$ auf mehrere Elemente der Zielmenge abbildet.

#align(center, $f: A arrow B, (x,y) arrow.bar x + y$)
Diese Abbildung ist bijektiv. \

Beweis:
#align(center, $f^(-1)({0}) = {(0,0)} \ f^(-1)({1}) = {(1,0)} \ f^(-1)({2}) = {(2,0)} \ f^(-1)({3}) = {(3,0)} \ f^(-1)({4}) = {(4,0)} \ f^(-1)({5}) = {(0,5)} \ f^(-1)({6}) = {(1,5)} \ f^(-1)({7}) = {(2,5)} \ f^(-1)({8}) = {(3,5)} \ f^(-1)({9}) = {(4,5)} \ f^(-1)({10}) = {(0,10)} \ f^(-1)({11}) = {(1,10)} \ f^(-1)({12}) = {(2,10)} \ f^(-1) ({13}) = {(3,10)} \ f^(-1)({14}) = {(4,10)} \ f^(-1)({15}) = {(0,15)}$)
#align(center, $f^(-1)({16}) = {(1,15)} \ f^(-1)({17}) = {(2,15)} \ f^(-1)({18}) = {(3,15)} \ f^(-1)({19}) = {(4,15)}$)


Da die Urbildmengen aller Elemente der Zielmenge einelementig sind, ist die Abbildung bijektiv. Es existiert also eine bijektive Abbildung, welche den Graphen $R$ besitzt.

= Aufgabe b   

Die Menge darf maximal ein Element besitzen. \

Angenommen, die Menge besitzt mehr Elemente. Dann gilt für $a, b in X, a != b$
#align(center, $(a, a) in X times X and (a,b) in X times X$)
Das bedeutet, dass $a$ auf $a$ abbildet, aber auch $a$ auf $b$ abbildet. Da $a$ dann auf mehrere Elemente der Zielmenge abbildet, ist die Abbildung nicht wohldefiniert. Die Menge darf also nicht mehr als ein Element enthalten.

