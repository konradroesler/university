#set document(title: "Übung 7, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "New Computer Modern")

#show heading: it => {

  if it.level == 1 {
    set text(size: 16pt)
  } else if it.level == 2 {
    set text(size: 14pt)
  } else if it.level >= 3 {
    set text(size: 12pt)
  }
  it   
  v(5pt)
}

#align(center, text(size:20pt)[Übung 7, Aufgabe 2])
#align(center, text(size:15pt)[Konrad Rösler])
#align(center, text(size:15pt)[#datetime.today().display("[day]. [month repr:long] [year]")])
\
\
= Aufgabe a 
$
lim_(x arrow 1) frac(x^n-1, x^m-1) = frac(n,m)
$
#underline("Beweis"):
Unter Verwendung der Quotientenregel für Grenzwerte und Linearkombinationen für Grenzwerte (13.6 und 13.7).
$
lim_(x arrow 1) frac(x^n-1, x^m-1) &= lim_(x arrow 1) frac(x-1,x-1) dot frac(1 + x + dots + x^(n-1), 1 +x + dots + x^(m-1)) \
&= lim_(x arrow 1) frac(1+x+dots+x^(n-1),1+x+dots+x^(m-1)) \
&= frac(lim_(x arrow 1) 1 + x + dots + x^(n-1), lim_(x arrow 1) 1 + x + dots + x^(m-1))\
&= frac(lim_(x arrow 1) 1 + lim_(x arrow 1) x + dots + lim_(x arrow 1) x^(n-1), lim_(x arrow 1) 1 + lim_(x arrow 1) x + dots + lim_(x arrow 1) x^(m-1))\
&= frac(1^0+1^1+dots+1^(n-1),1^0+1^1+dots+1^(m-1))\
&= frac(n,m) #h(10pt) checkmark
$

= Aufgabe b  
$
lim_(x arrow -infinity) frac(a_n x^n + dots + a_1 x + a_0, b_m x^m + dots + b_1 x + b_0) &= lim_(x arrow -infinity) frac(a_n x^n, b_m x^m)
$
== Fallunterscheidung 

=== Fall 1: n < m
$
lim_(x arrow -infinity) frac(a_n x^n, b_m x^m) = 0
$
=== Fall 2: n = m
$
lim_(x arrow -infinity) frac(a_n x^n, b_m x^m) = frac(a_n, b_m)
$
=== Fall 3: n > m 
=== Fall 3.1: $a_n$ und $b_n$ haben das gleiche Vorzeichen und sind beide gerade oder ungerade
$
lim_(x arrow -infinity) frac(a_n x^n, b_m x^m) = +infinity
$
=== Fall 3.2: $a_n$ und $b_n$ haben unterschiedliche Vorzeichen und eines ist gerade und das andere ungerade
$
lim_(x arrow -infinity) frac(a_n x^n, b_m x^m) = +infinity
$
=== Fall 3.3: $a_n$ und $b_n$ haben unterschiedliche Vorzeichen und sind beide gerade oder ungerade
$
lim_(x arrow -infinity) frac(a_n x^n, b_m x^m) = -infinity
$
=== Fall 3.4: $a_n$ und $b_n$ haben gleiche Vorzeichen und eines ist gerade und das andere ungerade
$
lim_(x arrow -infinity) frac(a_n x^n, b_m x^m) = -infinity
$