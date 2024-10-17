#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra  II\*],
  sheet-number: 3,
  problem-number: 1,
  doc
)

= Linearität
Seien $A$,$B$$in K^(n,n)$ und $lambda$, $mu$ $in K$. Dann gilt:
$ lambda dot tr(A)+mu dot tr(B)=lambda sum_(i=1)^n a_(i i)+mu sum_(i=1)^n b_(i i)=sum_(i=1)^n lambda a_(i i)+sum_(i=1)^n mu b_(i i)=sum_(i=1)^n lambda a_(i i)+mu b_(i i)=tr(lambda A+mu B) $
Dies beweist die Linearität der Abbildung. #endproof

= Transposition
Da die Transposition einer Matrix die Hauptdiagonaleinträge unverändert lässt, gilt:
$ tr(A)=sum_(i=1)^n a_(i i)=tr(A^T) $
Dies ist die zu beweisende Aussage. #endproof


= Matrizenmultiplikation
Aus der Kommutativität der Multiplikation im zugrundeliegenden Körper folgt:
$
tr(A B) = sum_(i = 1)^n (A B)_(i i)= sum_(i = 1)^n sum_(k = 1)^n a_(i k) b_(k i) = sum_(k= 1)^n sum_(i = 1)^n b_(k i) a_(i k) = sum_(k=1)^n (B A)_(k k) = tr(B A)
$
Dies ist die zu beweisende Aussage. #endproof

= Ähnlichkeit
Sei $T in G L_n (K)$, sodass $A=T B T^(-1)$ gilt. Die Richtigkeit dieses Satzes folgt nun direkt aus dem gerade bewiesenen Satz, denn es gilt:
$ tr(A)=tr(T B T^(-1))=tr(T T^(-1) B)=tr(I_n B)=tr(B) $
Dies entspricht der zu beweisenden Aussage. #endproof

= Algebraische Vielfachheit
Da $A$ diagonalisierbar ist, existieren $T in G L_n (K)$ sowie eine Diagonalmatrix $D in K^(n,n)$ mit Matrizeneinträgen $d_(i j)$, sodass gilt: $A=T D T^(-1)$, d.h. $A$ ist ähnlich zu $T$. Mit der gerade bewiesenen Aussage folgt: $ tr(A)=tr(D) $

Das charakteristische Polynom von $A$ entspricht dem Produkt der Einträge auf der Hauptdiagonale von $D-lambda I_n$, da $D$ obere Dreiecksform hat. Die algebraische Vielfachheit "zählt" daher die Anzahl der Vorkommnisse eines jeden Eigenwerts auf der Hauptdiagonalen von $D$, sodass gilt:
$ sum_(lambda in Lambda)^n a(f,lambda) lambda= sum_(i=1)^n d_( i i) $

Hieraus folgt direkt:
$ tr(A)=tr(D)=sum_(i=1)^n d_( i i)=sum_(lambda in Lambda)^n a(f,lambda) lambda $
Dies entspricht der zu zeigenden Aussage. #endproof