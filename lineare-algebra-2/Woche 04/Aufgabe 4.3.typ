#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra  II\*],
  sheet-number: 4,
  problem-number: 3,
  doc
)

= Eigenwertbestimmung
Wir berechnen die Determinante von $(A-lambda I_n)$ entsprechend der Formel für eine 2x2-Matrix und erhalten somit das charakteristische Polynom:
$ P_A (lambda)=lambda^2+2 mu lambda + omega^2=(lambda+(mu+sqrt(mu^2-omega^2)))(lambda+(mu-sqrt(mu^2-omega^2))) $
Somit liegen die folgenden beiden Eigenwerte vor:
$ lambda_1=-mu+sqrt(mu^2-omega^2) #h(3cm) lambda_2=-mu-sqrt(mu^2-omega^2) $

Da $mu>lambda$ gilt, ist die algebraische Vielfachheit der Eigenwerte jeweils gleich Eins. Mit Lemma 1.21 folgt direkt, dass die geometrische Vielfachheit aller Eigenwerte jeweils auch gleich Eins ist.


= Eigenvektorbestimmung

Wir suchen $v=vec(v_1,v_2),w=vec(w_1,w_2)$, für die gelten:

== Zum Eigenwert $lambda_1$
Für den Eigenwert $lambda_1$ suchen wir den Vektor $v$ (mit einem Freiheitsgrad), für den gilt:
$ mat(mu-sqrt(mu^2-omega^2),1;-omega^2,mu-sqrt(mu^2-omega^2)-2 mu) vec(v_1,v_2)=vec(0,0) $
$ ==> (mu-sqrt(mu^2-omega^2))v_1+v_2=-omega^2v_1+(-mu-sqrt(mu^2-omega^2)) v_2 $
$ ==> (mu+omega^2-sqrt(mu^2-omega^2))v_1=(-mu-1-sqrt(mu^2-omega^2))v_2 $
$ ==> v_1=(-mu-1-sqrt(mu^2-omega^2))/(mu+omega^2-sqrt(mu^2-omega^2)) v_2 $
Somit sind die Eigenvektoren zu $lambda_2$ in der folgenden Menge zu finden:
$ vec(v_1,v_2) in {vec((-mu-1-sqrt(mu^2-omega^2))/(mu+omega^2-sqrt(mu^2-omega^2)) dot k,k)|k in RR without {0} } $



== Zum Eigenwert $lambda_2$
Für den Eigenwert $lambda_2$ suchen wir den Vektor $v$ (mit einem Freiheitsgrad), für den gilt:
$ mat(mu+sqrt(mu^2-omega^2),1;-omega^2,mu+sqrt(mu^2-omega^2)-2 mu) vec(v_1,v_2)=vec(0,0) $
$ ==> (mu+sqrt(mu^2-omega^2))v_1+v_2=-omega^2v_1+(-mu+sqrt(mu^2-omega^2)) v_2 $
$ ==> (mu+omega^2+sqrt(mu^2-omega^2))v_1=(-mu-1+sqrt(mu^2-omega^2))v_2 $
$ ==> v_1=(-mu-1+sqrt(mu^2-omega^2))/(mu+omega^2+sqrt(mu^2-omega^2)) v_2 $
Somit sind die Eigenvektoren zu $lambda_2$ in der folgenden Menge zu finden:
$ vec(v_1,v_2) in {vec((-mu-1+sqrt(mu^2-omega^2))/(mu+omega^2+sqrt(mu^2-omega^2)) dot k,k)|k in RR without {0} } $

= Basis aus Eigenvektoren
Nach Satz 2.2 existiert eine solche Basis aus Eigenvektoren. Da $A$ zweidimensional ist, hat auch die Basis $B$ die Dimension zwei. Diese Basis ist gegeben durch:
$ B={vec((-mu-1-sqrt(mu^2-omega^2))/(mu+omega^2-sqrt(mu^2-omega^2)) dot ,1),vec((-mu-1+sqrt(mu^2-omega^2))/(mu+omega^2+sqrt(mu^2-omega^2)) dot ,1)} $
Da $mu>omega$ gilt, sind die Basiselemente linear unabhängig. #endproof

= Basis des Lösungsraums
Wie in Aufgabe 1,ii des diesigen Aufgabenblatts bewiesen, ist müssen alle Lösungen von (1) die Form $e^(A t) y_0$ haben, wobei $y_0$ durch (2) festgelegt wird. Somit ist ${e^(A t)}$ eine Basis des Lösungsraums. #endproof

= Lösung des linearen Gleichungssystems
Wie in Aufgabe 1,ii) zu beweisen war, löst folgende Funktion (und nur diese Funktion) das gegebene Gleichungssystem:
$ y(t)=e^(mat(0,1;omega^2,-2 mu) t) y_0 $ #endproof

