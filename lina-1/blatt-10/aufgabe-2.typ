#import "../utils.typ": *

#set document(title: "Übung 10, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

== Aufgabe i

Betrachte den Vektorraum 
$
"End"(V) = L(V, V)
$
dieser enthält alle linearen Abbildungen von $V$ nach $V$. Um die Dimension diese Vektorraums herauszufinden, hilft folgender Gedankengang:

  1. Wie sieht eine Basis von $"End"(V)$ aus? Nach Definition 3.27 der Dimension von Vektorräumen ist die Dimension eines endlich erzeugten Vektorraums gleich der Anzahl der Basisvektoren in einer beliebigen Basis des Vektorraums.

  2. Die nächste wichtige Frage (die für mich absolut nicht offensichtlich zu beantworten ist) lautet: Welche Vektoren, also lineare Abbildungen in $"End"(V)$ eignen sich als Basisvektoren?

  Die Idee ist, möglichst "kleine" oder "elementare" lineare Abbildung zu wählen, aus denen sich alle anderen Konstruieren lassen, welche gleichzeitg linear unabhängig sind. Um diese Frage zu beantworten können wir eine weitere Frage stellen: Wie konstruieren wir eine lineare Abbildung von $V$ nach $V$. Nach Beispiel 4.9 reicht es, die Werte einer linearen Abbildung für die Basisvektoren anzugeben. Daraus folgt die Konstruktion folgender Abbildungen:

  Sei $B := {b_i}_(i in {1, ..., n})$ eine Basis von $V$ mit der Dimension $n$.
  $
  f_(i, j): B -> V, space b arrow.bar cases(b_j space &b = b_i, 0 space &"sonst")
  $
  Eine Abbildung $f_(i,j) in "End"(V)$ bildet einen Basisvektor $b_i$ auf einen anderen Basisvektor $b_j$ ab, und alle anderen auf $0$. Es gibt $n^2$ diese Abbildungen, denn es gibt $n^2$ Möglichkeiten einen Vektor aus $B$ auf einen anderen Vektor aus $B$ abzubilden.

  3. Wir haben Kandidaten für eine Basis gefunden, müssen dies jedoch noch beweisen.

  Lineare Unabhängigkeit: Es reicht zu prüfen, ob sich eine der konstruierten Abbildungen $f_(i, j)$ durch die anderen Abbildungen für $f_(i,j)(b_i)$ konstruieren lässt. Es gilt 
  $
  f_(i,j)(b_i) = b_j
  $
  Für alle anderen gilt Abbildungen gilt 
  $
  f_(k,l)(b_i) = 0 space "wenn" space k != i space "oder" space f_(k,l)(b_i) = b_l space "wenn" space k = i
  $
  Entscheident ist, das nie $k = i$ und $l = j$ gelten wird. Es ist nicht möglich, einen Basisvektor $b_j$ als Linearkombination anderer Basisvektoren darzustellen. Also müssen die Abbildungen linear unabhängig sein.

  #italic[Hinweis: Das hier ist wahrscheinlich der verwirrenste Teil, aber entscheident:]

  Erzeugendensystem: Wähle eine beliebige Lineare Abbildung $g in "End"(V)$. Diese ist durch eine Zuordnung der Basisvektoren aus $B_V$ auf beliebige Vektoren aus $V$ definiert. $g$ ist also definiert durch
  $
  g: B_V -> V, space b -> v wide b in (b_i)_(i in {1, ..., n}), v in V
  $
  Wir betrachten jetzt $g(b_k)$, also die Konstruktion der linearen Abbildung für genau einen Basisvektor. Dann gilt für diesen Basisvektor 
  $
  g(b_k) = v, space v in V
  $
  $v$ lässt sich widerum als Linearkombination darstellen
  $
  v = sum_(i = 1)^n lambda_i b_i
  $
  #bold[Wichtig:] Wir können genau diese Linearkombination aber auch mit unseren selbst konstruierten $n^2$ Abbildungen $f_(m,n)$ konsturieren. Unzwar so:
  $
  v = sum_(i = 1)^n lambda_i f_(k,i)(b_k)
  $
  Der Index $k$ kommt hier von der wahl des einen Basisesvektors $b_k$ den wir hier betrachten. Der Index $i$ ist der selbe wie in der originellen Linearkombination. Diese alternative Darstellung von einem Vektor $v$ wird für jede Zuordnung eines Basisvektor aus $B_V$ durchgeführt.

  Sehr wichtig ist auch, nachzuvollziehen, warum sich diese vielen Abbildungen (es sind (n^2)) $f_(i,j)$ nicht "in die Quere" kommen. Die Antwort ist, dass eine Abbildung $f_(i,j)$ für alle $b_k$ mit $k != i$ einfach auf $0$ abbildet und deswegen für alle linearkombinationen außer einer irrelevant ist.

  Wir können also jede beliebige lineare Abbildung konstruieren.

  Somit haben wir eine Basis von $"End"(V)$ konstruiert. Die Dimension ist also $n^2$.
  #endproof

=
