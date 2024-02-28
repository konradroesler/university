#set document(title: "Übung 4, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it
  v(8pt)
}

#align(center, text(size: 22pt, "Übung 4, Aufgabe 3"))
#align(center, text(size: 17pt, "Konrad Rösler"))
#align(center, text(size: 17pt, datetime.today().display("[day]. [month repr:long] [year]")))

Es ist zu zeigen, dass die Folge $(x_n)_(n in NN)$ zu $c$ konvergiert, wobei $c > 1$ und $c in RR$ sowie $x_0 = 1$. Die Folge ist rekursiv definiert mit
#align(center, $x_(n+1) = sqrt(c x_n)$)

Wir verwenden eine ähnliche Beweisstruktur wie in 8.8.

1) $forall n in NN: x_n > 0$ \
Beweis per vollständiger Induktion:\
Induktionsanfang: $x_0 = 1 #h(5pt) checkmark$ Induktionsvorraussetzung: $forall n in NN: x_n > 0 #h(5pt)$ Induktionsbehauptung: $forall n in NN: x_(n+1) > 0$ \
Schritt:
#align(center, $x_n > 0$)
#align(center, $==> c x_n > 0$)
#align(center, $==> sqrt(c x_n) > 0$)
#align(center, $==> x_(n+1) > 0 #h(10pt) checkmark$)

2) $forall n in NN: x_n < c$ \
Beweis per vollständiger Induktion:\
Induktionsanfang: $x_0 = 1 < c #h(5pt) checkmark$ Induktionsvorraussetzung: $forall n in NN: x_n < c #h(5pt)$ Induktionsbehauptung: $forall n in NN: x_(n+1) < c$ \
Schritt:
#align(center, $x_n < c$)
#align(center, $==> x_n c < c c$)
#align(center, $==> x_n c < c^2$)
#align(center, $==> sqrt(x_n c) < c$)
#align(center, $==> x_(n+1) < c #h(5pt) checkmark$)

3) $forall n in NN: x_(n+1) >= x_n$
#align(center, $x_(n+1) - x_n$)
#align(center, $= sqrt(c x_n) - x_n$)
#align(center, [Aus 2) $c > x_n$ folgt]) 
#align(center, $c x_n > x_n^2$)
#align(center, $==> sqrt(c x_n) > x_n $)
#align(center, $==> x_(n+1) - x_n > 0$)
#align(center, $==> x_(n+1) > x_n #h(5pt) checkmark$)
Somit ist die Folge monoton steigend.

4) $lim_(n arrow infinity) x_n = x in RR^+$ \
Aus 3) folgt wegen der Definition der Monotonie, dass $(x_n)_(n in NN)$ monoton steigend ist. Aus 1) folgt weiterhin, dass $x_n$ nach unten mit 0 beschränkt ist. Nach Satz 8.6 konvergiert eine solche Folge.
#align(center, $exists x in RR: x := lim_(n arrow infinity) x_n$)
Aus 1) folgt auch $x in RR^+$.

5) $x = c$ \
#align(center, $x_(n+1) = sqrt(x_n c)$)
Konvergiert die Folge $(x_n)$, dann konvergieren auch alle Teilfolgen. Wir dürfen annehmen, dass die Werte $x_(n+1)$ und $x_n$ gegen den gleichen Wert konvergieren. Also
#align(center, $x = sqrt(c x)$)
#align(center, $x^2 = c x$)
#align(center, $x = c #h(5pt) checkmark$)

Wir haben somit gezeigt, dass die Folge $(x_n)$ einen Grenzwert in $RR^+$ besitzt und dieser Gleich $c$ ist.