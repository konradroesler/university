#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis  II\*],
  sheet-number: 4,
  problem-number: 1,
  doc
)

= Teilaufgabe a

Sei $p in X$. Für jede Umgebung $U_p$ von $p$ gilt $p in U_p$. Damit gilt auch ${p} subset.eq U_p$. Da $forall U_p in tilde(cal(U))_p$ gilt ${p} subset.eq U_p$, ist $cal(U)_p$ eine UGB von $p$.

= Teilaufgabe b

Sei $cal(O) in cal(P)(X)$. Dann ist $cal(O)$ endlich mit $cal(O) = {p_1, p_2, ..., p_n}$. Für $p_i$ mit $i = 1, ..., n$ gilt $p_i in cal(B)$. Dann gilt $cal(O) = union.big_(i in {1, ..., n}) {p_i}$. Also ist $cal(B)$ ein Basis der Topolgie. 

= Teilaufgabe c

Mit der diskreten Metrik ist jeder Punkt $p in X$ isoliert. D.h. jede einelementige Menge ${p}$ ist dann offen. Also gilt ${p} in cal(T)$. Weitherhin gilt für jede Indexmenge $I$ und beliebige Elemente $x_i in cal(T)$, dass ihre Vereinigung $union.big_(i in I) x_i$ in $cal(T)$ liegt. Also liegt jede Teilmenge $cal(O) = {p_1, p_2, ..., p_n}$ in $cal(T)$. Damit ist $cal(T) = cal(T)_1$, die feinste Metrik. 