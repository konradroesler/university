#set document(title: "Blatt 5, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it 
  v(8pt)
}

#align(center, text("Übung 5, Aufgabe 1", size: 22pt))
#align(center, text("Konrad Rösler", size: 17pt))
#align(center, text(datetime.today().display("[day]. [month repr:long] [year]"), size: 17pt))

= Aufgabe a 
Es ist zu zeigen:
#align(center, $A without (B union C) = (A without B) sect (A without C)$)
Beweis:
#align(center, $A without (B union C) \ limits(=)^(text("Z1.1")) {x | x in A} without ({x | x in B} union {x | x in C}) \ limits(=)^(text("Z1.7.a")) {x | x in A} without {x | x in B or x in C} \ limits(=)^(text("Z1.7.d")) {x | x in A and not(x in B or x in C)} \ limits(=)^(text("DeMorg.")) {x | x in A and (x in.not B and x in.not C)}$) 
Um die Distributivität der Konjunktion zu zeigen, verwenden wir eine Wahrheitstafel.
#align(center, $#scale(x:80%, y:80%)[$#table(
  columns: (30pt, 30pt, 30pt, auto, auto, auto, auto, auto),
  inset: 5pt,
  column-gutter: 0pt,
  align: horizon,
  [$A$], [$B$], [$C$], [$A and B$], [$A and C$], [$B and C$], [$A and (B and C)$], [$(A and B) and (A and C)$],
  $f$,$f$,$f$,$f$,$f$,$f$,$f$,$f$,
  $f$,$f$,$w$,$f$,$f$,$f$,$f$,$f$,
  $f$,$w$,$f$,$f$,$f$,$f$,$f$,$f$,
  $f$,$w$,$w$,$f$,$f$,$w$,$f$,$f$,
  $w$,$f$,$f$,$f$,$f$,$f$,$f$,$f$,
  $w$,$f$,$w$,$f$,$w$,$f$,$f$,$f$,
  $w$,$w$,$f$,$w$,$f$,$f$,$f$,$f$,
  $w$,$w$,$w$,$w$,$w$,$w$,$w$,$w$,
  )$]$)


#align(center, $ \ limits(=)^(text("Distr.")) {x | (x in A and x in.not B) and (x in A and x in.not C)} \ limits(=)^(text("Z.1.7.b")) {x | x in A and x in.not B} sect {x | x in A and x in.not C}  \ limits(=)^(text("Z.1.7.d")) (A without B) sect (A without C)$)
 
= Aufgabe b 
Zu zeigen: 
#align(center, $A without (B union C) = (A without B) without C$)
Beweis:
#align(center, $A without (B union C) = (A without B) without C \ limits(=)^(text("a")) {x | (x in A and x in.not B) and (x in A and x in.not C)}$)
Wir verwenden die bereits oben gezeigte Distributivität der Konjunktion.
#align(center, $A without (B union C) = (A without B) without C \ limits(=)^(text("a")) {x | x in A and (x in.not B and x in.not C)}$)
Die Assoziativität der Konjunktion zeigen wir auch mit einer Wahrheitstafel.
#align(center, $#scale(x:80%, y:80%)[$#table(
  columns: (30pt, 30pt, 30pt, auto, auto, auto, auto, auto),
  inset: 5pt,
  column-gutter: 0pt,
  align: horizon,
  [$A$], [$B$], [$C$], [$A and B$], [$A and C$], [$B and C$], [$A and (B and C)$], [$(A and B) and C$],
  $f$,$f$,$f$,$f$,$f$,$f$,$f$,$f$,
  $f$,$f$,$w$,$f$,$f$,$f$,$f$,$f$,
  $f$,$w$,$f$,$f$,$f$,$f$,$f$,$f$,
  $f$,$w$,$w$,$f$,$f$,$w$,$f$,$f$,
  $w$,$f$,$f$,$f$,$f$,$f$,$f$,$f$,
  $w$,$f$,$w$,$f$,$w$,$f$,$f$,$f$,
  $w$,$w$,$f$,$w$,$f$,$f$,$f$,$f$,
  $w$,$w$,$w$,$w$,$w$,$w$,$w$,$w$,
  )$]$)
#align(center, $limits(=)^(text("")) {x | (x in A and x in.not B) and x in.not C} \ limits(=)^(text("Z.1.7.d")) ({x | x in A and x in.not B}) without {x | x in C} \ limits(=)^(text("Z.1.7.d")) ({x | x in A} without {x | x in B}) without {x | x in C} \ = (A without B) without C$)