#import "../utils.typ": italic, bolditalic, page_header

#set document(title: "Übung 9, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 9, Aufgabe 1", "Konrad Rösler")

= Teilaufgabe a

#align(center, [$A$ ist abzählbar])

#italic[Beweis:] Da die Mengen $A_1, ..., A_n$ abzählbar unendlich sind, gibt es eine bijektive Abbildung von $NN$ nach $A_i$, $i in {1, ..., n}$. Für jede Menge $A_1, ..., A_n$ wird jeweils eine dieser Abbildungen ausgewählt. Wir können also das $n$-te Element $a_i_n$ der Menge $A_i$ definieren als Bild von $n in NN$ unter der bijektiven Abbildung von $NN$ in $A_i$. Ist die Menge $A_i$ endlich, wird eine Abbildung von ${1, ..., abs(A_i)}$ nach $A_i$ definiert.

Wir wählen das erste Element aus jeder Menge und konstruieren das erste Tupel $(a_1_1, a_2_1, ..., a_n_1)$. Mit jedem Schritt wird ein Element aus einer der Mengen betrachtet und alle Tupel mit diesem Element und allen Elementen, welche zuvor schon dazugenommen wurden. Bei jedem Schritt werden endlich viele Tupel konstruiert, da von jeder Menge $A_i$ die Elemente einer endlichen Menge betrachtet werden. Also können alle Tupel durchnummeriert werden. 

Diese Nummerierung definiert eine bijektive Abbildung von $NN$ nach $A$. Deswegen sind $A$ und $NN$ gleichmächtig. Also ist $A$ abzählbar unendlich.

= Teilaufgabe b

#align(center, [$A$ ist abzählbar])

#italic[Beweis:] Wie in Teilaufgabe a) wird unter Verwendung der Abzählbarkeit von $B_i$, $i in {1, ..., k}$ für dieser Mengen eine bijektive Abbildung von $NN$ nach $B_i$ definiert. So definieren wir das $n$-te Element der Menge $B_i$ als Bild von $n$ unter der Abbildung von $NN$ nach $B_i$. Wir in Teilaufgabe a) wird die Quelle bei endlichen Mengen auf ${1, ..., abs(B_i)}$ eingeschränkt. Wir verwenden die Notation $a_i_n$. 

Wir beschreiben ein Verfahren, um eine bijektive Abbildung von $NN$ auf $B$ zu definieren. Dazu definieren wir den Begriff Stufe. Sei $(M, m)$ eine Stufe. Dann ist $M$ eine Menge und das erste Element dieser Stufe das Element $b_1_m$. Der Nachfolger eines Elements $b_i_j$ einer Stufe ist $b_(i+1)_(j-1)$. Elemente der Form $b_i_1$ oder $b_k_j$ besitzen keine Nachfolger. So hat jede Stufe endlich viele Elemente, die Elemente können also durchnummeriert werden. Nun werden alle Stufen der Reihe nach beginnend bei $m = 1$ in aufsteigender Reihenfolge durchnummeriert. 

So definieren wir eine bijektive Abbildung von $NN$ nach $B$. Daraus folgt, dass $B$ abzählbar ist.

= Teilaufgabe c

#bolditalic[Fall 1:] $M$ ist abzälbar 

Wegen der Abzählbarkeit von $M$ existiert eine bijektive Abbildung zwischen $NN$ und $M$. Jedes Element in $M$ erhält so einen Index $n$.

Definiere die Mengen $M_0, M_1$ wie folgt:
$
M_0 := {m in M | n mod 2 = 0, n "ist das Urbild von" m "unter der bijektiven Abbildung"} \
M_1 := {m in M | n mod 2 = 1, n "ist das Urbild von" m "unter der bijektiven Abbildung"}
$
$M_0$ behält seine Bedeutung im Kontext der Aufgabenstellung. Die Mengen $M_0, M_1$ sind abzählbar. Es gilt $M_1 = M backslash M_0$. Daraus folgt, dass $M_0$ und $M_1$ gleichmächtig sind. Also ist die Bedingung aus der Aufgabenstellung erfüllt. 

#bolditalic[Fall 2:] $M$ ist überabzählbar

Aus Teilaufgabe 2 folgt, dass zwei abzählbare Mengen nicht zu einer überabzählbaren vereinigt werden können. Es existiert mit Sicherheit eine abzählbare unendliche Teilmenge von $M$ existiert. Da $M backslash M_0 union M_0 = M$ gilt, muss $M backslash M_0$ überabzählbar sein. Die Bedingung aus der Aufgabenstellung ist somit erfüllt.

