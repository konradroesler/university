#set document(title: "Übung 6, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern", size: 12pt)

#show heading: it => {
  set text(size: 18pt)
  it  
  v(5pt)
}

#align(center, text(size: 22pt)[Übung 6, Aufgabe 3])
#align(center, text(size: 18pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

= Aufgabe a 
#align(center, $text("cosh")(x+y) = text("cosh")(x)text("cosh")(y)+text("sinh")(x)text("sinh")(y)$) 
\
#align(center, $text("cosh")(x+y) = frac(1,2) text("exp")(x+y) + frac(1,2) text("exp")(-x-y)$)
#align(center, $= frac(1,2) text("exp")(x) text("exp")(y) + frac(1,2) text("exp")(-x) text("exp")(-y) = star.filled$)
\
#align(center, $text("cosh")(x)text("cosh")(y)+text("sinh")(x)text("sinh")(y)$)
#align(center, $= (frac(1,2) text("exp")(x) + frac(1,2) text("exp")(-x))(frac(1,2) text("exp")(y) + frac(1,2) text("exp")(-y))$)
#align(center, $op(plus) (frac(1,2) text("exp")(x) - frac(1,2) text("exp")(-x))(frac(1,2) text("exp")(y) - frac(1,2) text("exp")(-y))$)
#align(center, $= frac(1,4) text("exp")(x) text("exp")(y) + frac(1,4) text("exp")(x) text("exp")(-y) + frac(1,4) text("exp")(-x) text("exp")(y)$)
#align(center, $op(plus) frac(1,4) text("exp")(-x) text("exp")(-y) + frac(1,4) text("exp")(x) text("exp")(y) - frac(1,4) text("exp")(x) text("exp")(-y)$)
#align(center, $- frac(1,4) text("exp")(-) text("exp")(y) + frac(1,4) text("exp")(-x) text("exp")(-y)$)
#align(center, $= frac(1,2) text("exp")(x) text("exp")(y) + frac(1,2) text("exp")(-x) text("exp")(-y) = star.filled$)

= Aufgabe b  

#align(center, $text("sinh")(x+y) = text("cosh")(x)text("sinh")(y)+text("cosh")(x)text("sinh")(y)$) 
\
#align(center, $text("sinh")(x+y) = frac(1,2) text("exp")(x+y) - frac(1,2) text("exp")(-x-y)$)
#align(center, $= frac(1,2) text("exp")(x) text("exp")(y) + frac(1,2) text("exp")(-x) text("exp")(-y) = star.filled$)
\
#align(center, $text("cosh")(x)text("sinh")(y)+text("sinh")(x)text("cosh")(y)$)
#align(center, $= (frac(1,2) text("exp")(x) + frac(1,2) text("exp")(-x))(frac(1,2) text("exp")(y) - frac(1,2) text("exp")(-y))$)
#align(center, $op(plus) (frac(1,2) text("exp")(x) - frac(1,2) text("exp")(-x))(frac(1,2) text("exp")(y) + frac(1,2) text("exp")(-y))$)
#align(center, $= frac(1,4) text("exp")(x) text("exp")(y) - frac(1,4) text("exp")(x) text("exp")(-y) + frac(1,4) text("exp")(-x) text("exp")(y)$)
#align(center, $op(minus) frac(1,4) text("exp")(-x) text("exp")(-y) + frac(1,4) text("exp")(x) text("exp")(y) + frac(1,4) text("exp")(x) text("exp")(-y)$)
#align(center, $- frac(1,4) text("exp")(-) text("exp")(y) - frac(1,4) text("exp")(-x) text("exp")(-y)$)

#align(center, $= frac(1,2) text("exp")(x) text("exp")(y) - frac(1,2) text("exp")(-x) text("exp")(-y) = star.filled$)

= Aufgabe c  

#align(center, $text("cosh")^2(x) - text("sinh")^2(x) = 1$)
#align(center, $= text("cosh")(x)text("cosh")(x) - text("sinh")(x)text("sinh")(x)$)
#align(center, $= (frac(1,2) text("exp")(x) + frac(1,2) text("exp")(-x))(frac(1,2) text("exp")(x) + frac(1,2) text("exp")(-x))$)
#align(center, $op(minus) (frac(1,2) text("exp")(x) - frac(1,2) text("exp")(-x))(frac(1,2) text("exp")(x) + frac(1,2) text("exp")(-x))$)
#align(center, $= frac(1,4) text("exp")(x) text("exp")(x) + frac(1,4) text("exp")(x) text("exp")(-x) + frac(1,4) text("exp")(-x) text("exp")(x)$)
#align(center, $op(plus) frac(1,4) text("exp")(-x) text("exp")(-x) - frac(1,4) text("exp")(x) text("exp")(x) + frac(1,4) text("exp")(x) text("exp")(-x)$)
#align(center, $op(plus) frac(1,4) text("exp")(-x) text("exp")(x) - frac(1,4) text("exp")(-x) text("exp")(-x)$)
\
#align(center, $text("exp")(x) text("exp")(-x) = text("exp")(x-x) = text("exp")(0) = 1$)
