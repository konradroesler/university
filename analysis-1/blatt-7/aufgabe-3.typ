#set document(title: "Übung 7, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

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

#align(center, text(size:20pt)[Übung 7, Aufgabe 3])
#align(center, text(size:15pt)[Konrad Rösler])
#align(center, text(size:15pt)[#datetime.today().display("[day]. [month repr:long] [year]")])
\
\
$
f text("injektiv") <==> f text("streng monoton")
$
#underline("Beweis"): \

Für den Spezialfall, dass $I$ einelementig ist, ist $f$ injektiv, da $f(x) = f(x) ==> x = x$ und streng monoton, da die Aussage leer ist.

"$<==$", Beweis durch Kontraposition: \

Ist $f$ nicht injektiv, dann existieren $x_1, x_2$ sodass $f(x_1) = f(x_2)$ und $x_1 != x_2$ gilt. Für diese $x_1, x_2$ gilt dann weder $f(x_1) < f(x_2)$ noch $f(x_1) > f(x_2)$. Somit ist die Funktion nicht streng monoton wachsend oder fallend, also nicht streng monoton. 

"$==>$": Beweis durch Kontraposition \ 

Ist $f$ nicht streng monoton, also weder streng monoton wachsend noch streng monoton fallend, dann muss an einer Stelle $b in I$ ein Monotoniewechsel stattfinden. Wähle $a < b < c text("mit") a,b in I$. Für die Funktionswerte gilt dann $f(a) <= f(b)$ und $f(b) >= f(c)$ oder $f(a) >= f(b)$ und $f(b) <= f(c)$. Für den Fall der Gleichheit zweier Funktionswerte folgt direkt, dass $f$ nicht injektiv ist, da $f(a) = f(b)$ aber $a < b$, also $a!=b$ gilt (analog für $b$ und $c$). Wir können also annehmen, dass die Funktionswerter echtkleiner und echtgrößer sind. Es kann nun zwischen zwei Fällen unterschieden werden.

=== Fall 1: $f(a) < f(b)$ und $f(b) > f(c)$
Wähle $m = max(f(a), f(c))$. Dann gilt $f(a) <= m < f(b)$ sowie $f(c) <= m < f(b)$.
Definieren wir nun zwei Intervalle 
$
I_1 := [a,b[ text("  sowie  ") I_2 := space ]b, c]
$
Insbesondere gilt $I_1 sect I_2 = emptyset$. Unter Anwendung des Zwischenwertsatzes, insbesondere Bemerkung 3.10,können wir nun ein $n_1 in I_1$ wählen, sodass $f(a)<f(n_1)<f(b)$ gilt und ein $n_2 in I_2$ wählen, sodass $f(c) < f(n_2) < f(b)$ gilt. Wähle weiterhin $n_1$ und $n_2$ so, dass $f(n_1) = f(n_2)$ gilt. Dann ist die Bedingung für die Injektivität von $f$ nicht erfüllt, denn es gilt $f(n_1) = f(n_2)$ aber $n_1 != n_2$.

=== Fall 2: $f(a) > f(b)$ und $f(b) < f(c)$

Wähle $m = min(f(a), f(c))$. Dann gilt $f(a) >= m > f(b)$ sowie $f(c) >= m >f(b)$. Definieren wir nun zwei Intervalle 
$
I_1 := [a, b[ text("  sowie  ") I_2 := space ]b,c]
$
Insbesondere gilt $I_1 sect I_2 = emptyset$. Unter Anwendung des Zwischenwertsatzes, insbesondere Bemerkung 3.10, können wir nun ein $n_1 in I_1$ wählen, sodass $f(a) > f(n_1) > f(b)$ gilt und ein $n_2 in I_2$ wählen, sodass $f(c) > f(n_2) > f(b)$ gilt. Wähle weiterhin $n_2$ und $n_2$ so, dass $f(n_1) = f(n_2)$ gilt. Dann ist die Bedingung für die Injektivität von $f$ nicht erfüllt, denn es gilt $f(n_1) = f(n_2)$ aber $n_1 != n_2$.
