#set document(title: "Übung 7, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "New Computer Modern")

#show heading: it => {
  set text(size: 16pt)
  it   
  v(5pt)
}

#show enum: it => {
  let i = 0
  let letters = ($alpha$, $beta$, $gamma$, $delta$)
  for child in it.children {
    [#letters.at(i)) $space$ #child.body\ ]
    i += 1
  }
}

#align(center, text(size:20pt)[Übung 7, Aufgabe 1])
#align(center, text(size:15pt)[Konrad Rösler])
#align(center, text(size:15pt)[#datetime.today().display("[day]. [month repr:long] [year]")])
\
\
Hinweis: Mein Mathelehere sagte einst: "Namen sind Schall und Rauch." Dementsprechend habe ich im Vergleich zu 11.7 die Bedeutung von $k$ und $x$ vertauscht. (sry)

Sei $A subset RR$ mit $A != emptyset$ und sei $A$ nach unten beschränkt $==> exists inf A$

#underline("Beweis"):

Behauptung $(star)$: 

#align(center, $exists space ([x_n,k_n])_(n in NN) text("also eine Folge von Intervallen, so dass")$)
+ $[x_0, k_0] supset [x_1, k_1] supset dots supset [x_n, k_n] supset [x_(n+1), k_(n+1)] supset dots$
+ $k_n in A$
+ $forall x in A: x >= x_n$ d.h. $x_n$ ist eine obere Schranke von $A$
+ $k_n - x_n <= 2^(-n)(k_0 - x_0)$

Beweis der Behauptung $(star)$ per vollständiger Induktion.

#underline("Anfang"): $n = 0$ \

+ $[x_0, k_0] supset [x_0, k_0]$ 
+ $A != emptyset ==> exists space k_0:k_0 in A$ 
+ $A$ nach unten beschränkt $==> exists space x_0 in RR: forall x in A : x >= k_0$
d.h. $exists$ eine obere Schranke (Def 11.5) von $A$. \
+ $k_0 - x_0 <= 2^(-0)(k_0 - x_0) = k_0 - x_0$ 


$==> exists space [x_n, k_n]$ mit $alpha), beta), gamma), delta)$
#align(center, $checkmark$)
#underline("Schritt"): $n arrow n+1$ \

Sei $M := display(frac(k_n + x_n, 2))$ \
Es gilt #underline("entweder") $A sect space [x_n, M[ space = emptyset wide (1)$ \
$wide wide space space$ #underline("oder") $A sect space [x_n, M[ space != emptyset wide(2)$ 

Fall (1): $k_(n+1) := k_n$ und $x_(n+1) := M$ \
offenbar gilt $k_(n+1) >= M space $ \
+ $[x_n, k_n] supset [M, k_n]$
+ $k_(n+1) = k_n$
+ $k_(n+1) = k_n$
+ $k_0 - x_0 <= 2^(-n-1)(k_(n+1)-x_(n+1))$
$==> space [x_(n+1), k_(n+1)]$ mit $alpha), beta), gamma), delta)$

Fall (2): $==> exists space k_(n+1) in A sect [x_n, M[$, offenbar gilt $k_(n+1) < M$ und $k_(n+1) >= x_n$. Sei $x_(n+1) := x_n ==> exists [x_(n+1), k_(n+1)]$ mit $alpha), beta), gamma), delta)$.

Damit ist die Behauptung $(*)$ bewiesen.
#align(center, $checkmark$)

$(x_n)_(n in NN)$ monoton steigend, beschränkt (nach oben durch $k_0$) \

$==> exists space x in RR: limits(lim)_(n arrow infinity) x_n = x$

Noch zu zeigen: $x = inf A$ Also z.z. 1) und 2) von Def 11.6.

#underline("Beweis"):

1) $forall x in A: x >= x_n$ wegen $gamma)$ oben $==> x >= X$\
X ist also eine untere Schranke von A.
#align(center, $checkmark$)
2) Angenommen, $exists space X': (forall x in A: x>= X' text("und") X' > X)$ \

$==> X'-X > 0 ==> exists space n: k_n -x_n limits(op(>=))^delta 2^(-n)(k_0-x_0) > X' - X <= X' - X_n$ \
$==> k_n < X'$ dies ist ein Widerspruch \
$==> X' >= X ==> X >= X'$
#align(center, $checkmark$)
#align(center, $==> X = inf A$)