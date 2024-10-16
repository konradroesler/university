#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Analytische Geometrie  II\*],
  sheet-number: 13,
  problem-number: 2,
  doc
)

Da $P_0,dots,P_n$ eine projektive Basis bilden, sind die Basen der diesen Punkten zugrunde liegenden Spanne (ist das der richtige Plural??), d.h. die Vektoren in der Menge ${v_0,dots,v_n}$, linear unabhängig. Ferner sind auch jegliche Skalierungen (mit Ausnahme von $lambda_i=0$ dieser Vektoren, d.h. die folgende Menge, linear unabhängig:
$ B_(lambda_0,dots,lambda_n):={lambda_0 v_0,dots,lambda_n v_n} #h(5mm) ,lambda_i eq.not 0 $
Da $V$ Dimension $n+1$ hat und wir $n+1$ linear unabhängige Vektoren in $V$ gefunden haben, bilden genau diese $n+1$ Vektoren eine ganze Klasse von Basen $B_(lambda_0,dots,lambda_n)$ von $V$. Für jedes Element aus dieser Klasse an Basen ist die zweite Bedingung erfüllt. $checkmark$

Nun gilt, da $B_(lambda_0,dots,lambda_n)$ eine Basis von $V$ ist, dass gilt:
$ v_(n+1)=sum_(i=0)^n mu_i lambda_i v_i $
Wähle nun jene Werte für die Basis $B_(lambda_0,dots,lambda_n)$, so dass $lambda_i=1$ gilt, falls $mu=0$ gilt und sonst $lambda_i:=1/mu_i$ gilt. Mit dieser ausgezeichneten Basis $B^*$ folgt, dass gilt:
$ v_(n+1)=sum_(i=0) v_i $
Somit ist auch die dritte Bedingung erfüllt. $checkmark$

Unsere ausgezeichnete Basis $B^*$ erfüllt auch die erste Bedingung, da für $lambda_j eq.not 0$ (was wir ja ausgeschlossen haben) und alle $j in {0,dots,n}$ gilt: $"Span"(lambda_j v_j)="Span"(v_j)=P_j$.  $checkmark$

Da die Wahl unserer Basis $B^*$ direkt von der Wahl von $v_(n+1)$ abhängt, ist die Wahl von $v_(n+1)$ die einzige Freiheit, die wir zur Erfüllung der ersten drei Bedingungen haben. Jedoch gilt $P_(n+1)="Span"{v_(n+1)}$, sodass für einen vorgegebenen projektiven Punkt $P_(n+1)$ der zugehörige Vektor $v_(n+1)$ bis auf einen nichtnulligen Faktor $chi$ eindeutig festgelegt ist. Somit gilt für alle zu $P_(n+1)$ gehörenden Vektoren $tilde(v)_(n+1)$:
$ tilde(v)_(n+1)=chi v_(n+1) #h(5mm) , chi eq.not 0 $
Es folgt:
$ tilde(v)_(n+1)=chi v_(n+1)=sum_(i=0)^n chi mu_i lambda_i v_i $
Somit muss man jene Basis aus der Klasse an Basen wählen, für die $lambda_i=1/chi$ gilt, falls $mu_i=0$ gilt und sonst $lambda_i=1/(chi dot mu_i)$. Es ergibt sich, dass die neue ausgezeichnete Basis aus fast den gleichen Basisvektoren wie die alte ausgezeichnete Basis besteht, denn die neuen Basisvektoren sind um den Faktor $1/chi$ skaliert. Somit sehen wir, dass auch die vierte Bedingung erfüllt ist. 

Somit haben wir die Existenz von $n+2$ Vektoren mit den geforderten Eigenschaften gezeigt. 

#endproof