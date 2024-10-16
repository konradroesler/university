#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 2,
  problem-number: 3,
  doc
)


Seien $v_a in RR^n$, $v_b in RR^n$, $lambda_a in RR$ und $lambda_b in RR$ durch die Gleichungen folgenden Gleichungen definiert:
$ lambda=lambda_a+i lambda_b \ v=v_a+i v_b $

Somit gelten folgende zwei Gleichungen: 
$ A v= A v_a+i A v_b \ lambda v=(lambda_a+i lambda_b)(v_a+i v_b)=lambda_a v_a - lambda_b v_b + i(lambda_a v_b +lambda_b v_a) $
Die Aufteilung auf Real- und Imaginärteil ergibt folgende, aus der Betrachtung des Imaginärteils folgende, für den Beweis zentrale Gleichung:
$ A v=lambda v <==> A v_b=lambda_a v_b +lambda_b v_a $
Nun sind wir in der Lage, $A overline(v)$ zu betrachten:
$ A overline(v)=A v_a-i A v_b=A v_a+i A v_b-2i A v_b = A v -2i (lambda_a v_b+lambda_b v_a)=lambda v-2i (lambda_a v_b+lambda_b v_a) \ = (lambda_a+i lambda_b)(v_a+i v_b)-2i (lambda_a v_b+lambda_b v_a) =lambda_a v_a-lambda_b v_b-i(lambda_a v_b+lambda_b v_a)= overline(lambda v)=overline(lambda) overline(v) $
Daher ist $overline(v)$ ein Eigenvektor zum Eigenwert $overline(lambda)$, wenn $v$ ein Eigenvektor zum Eigenwert $lambda$ ist.
#endproof


