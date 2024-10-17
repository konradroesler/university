#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 7,
  problem-number: 1,
  doc
)

$
ip("ha", "lo")
$
Was ist das denn für ein Skalarprodukt? #emoji.hippo

Und weils so schön ist: #emoji.giraffe 

Ist echt schön hier, aber warst du schonmal am Nordpol? #emoji.golfing #emoji.snowman


#text(fill: blue,[Wie berechnet man eine Jordan-Normalform? (Mitschrift der Übung)

- Berechne Eigenwerte $lambda$
- Wähle $lambda_1$ und definiere $g:=f-lambda_1 id_V$
- $exists m_1 in NN: ker(g_1^m_1)=ker(g_1^(m_1+1))$
- Wähle $U:=im(g_1^m_1)$, $W:=ker(g_1^m_1)$
- Sei $d:=dim(W)$ und $d_1 <= d$. 
- Aus der Definition von $W$ folgt $g_1|_W$ ist nilpotent mit Index $d_1 <=m_1$ (und $g_1|_U$ ist bijektiv, aber das ist gerade egal)
- Finde $w$, sodass gilt: $f^(d_1-1)(w) eq.not 0$ als Beweis von Wert für $d_1$
- Konstuiere Krylov-Raum $cal(K)_(d_1) (g_1,w_1)$ mit Basis $B={g_1^(d_1-1) (w_1), dots, g_1 (w_1),w_1}$ (Die "falsche" Reihenfolge ist anscheinend wichtig) 
- Es gilt $W=cal(K)_(d_1) (g_1,w_1) oplus tilde(W)$ mit $tilde(W)=(cal(K) (g_1^*,h))^circ$
- Füttere den Algorithmus wieder mit $W:=tilde(W)$. Endlich viele Wiederholungen ergeben Basisvektoren
- Bestimme die darstellende Matrix #emoji.hippo


])