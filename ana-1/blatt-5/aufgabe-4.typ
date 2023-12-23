#set document(title: "Blatt 5, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it 
  v(8pt)
}

#align(center, text("Übung 5, Aufgabe 4", size: 22pt))
#align(center, text("Konrad Rösler", size: 17pt))
#align(center, text(datetime.today().display("[day]. [month repr:long] [year]"), size: 17pt))

= Aufgabe a
#align(center, $F(C) := A without g(B without f(C)) \ F(C) := {x | x in A and x in.not g(B without f(C))} \ F(C) := {x | x in A and x in.not {x | f(x) in B without f(C)}} \ F(C) := {x | x in A and x in.not {x | f(x) in B and f(x) in.not {y | y = f(x), x in C}}} \ F(C) := {x | x in A and x in.not {x | f(x) in B and x in.not C}}$)

Betrachte ein $x in F(C)$. Dann gilt auch $x in C$