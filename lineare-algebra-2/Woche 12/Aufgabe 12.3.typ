#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Analytische Geometrie  II\*],
  sheet-number: 12,
  problem-number: 3,
  doc
)

= Teilaufgabe i
Angenommen, $f(P)$, $f(Q)$ und $f(R)$ seien affin abhängig (hiermit meinen wir, dass sie nicht affin unabhängig sind). Dann existiert ein $lambda in K$, sodass gilt:
$ arrow(f(P) f(Q))=lambda arrow(f(P) f(R)) $
Hieraus folgt, dass eine affine Gerade $ A(W):={S in A(V)|S=mu arrow(f(P) f(Q))+f(P), mu in K} $ existiert, für die $f(P)$,$f(Q)$,$f(R)$  $in A(W)$ gilt, d.h., dass sie kollinear sind. 

Per Vorraussetzung der Aufgabenstellung folgt, dass nun auch $P,Q$ und $R$ kollineare Punkte sind, d.h. es existiert ein $chi in K$, sodass gilt:
$ arrow(P Q)=chi arrow(P R) $
Dies bedeutet, dass $P,Q$ und $R$ affin abhängig (wie oben definiert) sind. 

Per Kontraposition dieser Erkenntnis folgt, dass aus der affinen Unabhängigkeit von $P,Q,R$ die affine Unabhängigkeit von $f(P),f(Q),f(R)$ folgt. #endproof


= Teilaufgabe ii
Sei die affine Gerade durch $P$ und $Q$ definiert:
$ G:={R in A(V)|R=lambda arrow(P Q)+P} $
Die affine Bildgerade sei durch $f(P)$ und $f(Q)$ definiert:
$ H:={S in A(V)|S=lambda arrow(f(P)f(Q))+f(P)} $

Per Aufgabenstellung ist bekannt, dass aufgrund der Kollinearität für jeden Punkt $R in G$ gilt, dass dann $f(R) in H$ folgt, d.h. 
$ f(G) subset.eq H $

Aus Teilaufgabe i ist bekannt, dass für einen Punkt $S in H$ gilt, dass ihr Urbild $f^(-1) (S) in G$ gilt. Da $f$ bijektiv ist, gilt, dass $R in G$ gilt, wenn $f(R) in H$ gilt. Es folgt:
$ H subset.eq f(G) $
Aus diesen beiden Erkenntnissen folgt, dass gilt:
$ f(G)=H $
Dies bedeutet insbesondere, dass $f(G)$ eine affine Gerade ist, wenn $G$ eine affine Gerade ist. #endproof

= Teilaufgabe iii
Es seien $P,P',Q,Q'$ so gewählt, dass gilt:
$ G={S in A(V)|S=lambda arrow(P Q)+P} $
$ G'={R in A(V)|R=lambda arrow(P' Q')+P'} $

Aufgrund der Parallelität der affinen Geraden folgt, dass $arrow(P Q)$ und $arrow(P' Q')$ linear abhängig sind. 

Es folgt, dass sowohl die drei Punkte $P$,$Q$,$P'$ und die drei Punkte $P$,$Q$,$Q'$ jeweils kollinear sind. 

Per Konstruktion von $f$ folgt, dass dann auch $f(P),f(Q),f(P')$ und $f(P)$,$f(Q)$,$f(Q')$ jeweils kollinear sind.

Nun gilt:
$ f(G)={S in A(V)|S=lambda arrow(f(P)f(Q))+f(P)} $
$ f(G')={R in A(V)|R=lambda arrow(f(P')f(Q'))+f(P')} $

Nach Aufgabenteil ii sind diese beiden Mengen affine Geraden. 

Aus der Kollinearität der beiden Tripel an Bildpunkten folgt direkt, dass die affinen Punkte $f(P)$,$f(P')$,$f(Q)$ und $f(Q')$ auf einer affinen Gerade liegen. 

Somit sind $f(G)$ und $f'(G)$ parallele Geraden. #endproof