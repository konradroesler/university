#set document(title: "Übung 6, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern", size: 12pt)

#show heading: it => {
  set text(size: 18pt)
  it  
  v(5pt)
}

#align(center, text(size: 22pt)[Übung 6, Aufgabe 1])
#align(center, text(size: 18pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

= Aufgabe a 

#align(center, $display(B_(a)(x) := limits(sum)_(n=0)^(infinity) binom(a, n) x^n)$)
Diese Reihe konvergiert absolut.

#underline("Beweis"):

Quotientenkriterium

#align(center, $display(frac(abs(a_(n+1)), abs(a_n)))$)
#v(5pt)
#align(center, $display(= frac(abs(binom(a,n) x^(n+1)), abs(binom(a,n) x^n)) )$)
#v(5pt)
#align(center, $display(= abs(frac(frac(a dot (a-1) dot ... dot (a-n), (n+1)!) x, frac(a dot (a-1) dot ... dot (a-n+1), n!))) )$)
#v(5pt)
#align(center, $display(= abs(frac(a dot (a - 1) dot ... dot (a-n) dot n!, a dot (a-1) dot ... dot (a-n+1) dot (n+1)!)x))$)
#v(5pt)
#align(center, $display(= abs(frac(a-n, n+1) x))$)
#v(5pt)
#align(center, $display(= abs(frac(a+1-1-n, n+1) x))$)
#v(5pt)
#align(center, $display(= abs(frac(a+1,n+1) x - frac(n+1, n+1) x))$)
#v(5pt)
#align(center, $display(= abs(frac(a+1,n+1) x - x))$)
#v(5pt)
#align(center, $display(limits(lim)_(n arrow infinity) abs(frac(a+1,n+1) x - x))= abs(-x) = abs(x) <= theta < 1$)
Das der Betrag von $x$ kleiner als 1 ist, folgt aus der Aufgabenstellung.
#align(center, $checkmark$)

= Aufgabe b  

#align(center, "keine Abgabe")