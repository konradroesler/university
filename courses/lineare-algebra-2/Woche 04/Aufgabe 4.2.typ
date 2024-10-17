#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra  II\*],
  sheet-number: 4,
  problem-number: 2,
  doc
)

= Aufgabenteil i
Wir beweisen die Aussage mittels den Untervektorraumaxiomen. Seien hierzu $y_1,y_2 in cal(L)$ und $mu in RR$. Der Untervektorraum ist nicht leer, da $y_0(t):=0$ trivialerweise in der Lösungsmenge liegt. 

Nun prüfen wir die Abgeschlossenheit der Addition:
$ y_1(t),y_2(t) in cal(L) $ 
$ ==> d/(d t)y_1(t)+y_2(t)=d/(d t) y_1(t)+d/(d t) y_2(t)=A y_1(t)+A_y_2(t)=A(y_1(t)+y_2(t)) $
$ ==> (y_1(t)+y_2(t)) in cal(L) #h(3mm) checkmark $
Nun prüfen wir die Abgeschlossenheit der skalaren Multiplikation
$ y_1(t) in cal(L), mu in RR $ 
$ ==> d/(d t) mu dot y_1(t)=mu dot d/(d t) y_1(t)=mu dot A y_1(t)=A(mu dot y_1(t)) $
$ ==> (mu dot y_1(t)) in cal(L) #h(3mm) checkmark $
Somit sind die Untervektorraumaxiome wahr und $cal(L)$ ist tatsächtlich ein Untervektorraum von $cal(D)$. #endproof

= Aufgabenteil ii
Es gilt, da die Exponentialfunktion per Definition niemals gleich Null ist und $v$ per Aufgabenstellung nicht der Nullvektor ist: $ y(t) in cal(L) <==> d/(d t) e^(lambda t) v=A e^(lambda t)v <==> e^(lambda t) lambda v=e^(lambda t) A v <==> lambda v=A v <==> (lambda,v) "ist Eigenpaar von " A $ #endproof

= Aufgabenteil iii
Seien für $j in {1,...,k}$  $mu_j in RR$. Die Äquivalenz der zwei Aussagen folgt wieder direkt aus dem Umstand, dass die Exponentialfunktion über $R$ stets Werte größer als Null annimmt (d.h. $forall j in {1,...,k}: e^(lambda_j t)>0)$:
$ {v_1,...,v_k} "sind linear unabhängig in" RR^n $
$ <==> (sum_(j=0)^k mu_j v_j=0 => mu_1=...=mu_k=0) $
$ <==> (sum_(j=0)^k mu_j e^(lambda_j t)v_j=0 => mu_1e^(lambda_1 t)=...=mu_k e^(lambda_k t)=0 ) $
$ <==> (sum_(j=0)^k mu_j e^(lambda_j t)v_j=0 => mu_1=...=mu_k =0 )  $
$ <==> (sum_(j=0)^k mu_j y_j (t)=0 => mu_1=...=mu_k=0 )   $
$ <==> {y_1(t),...,y_k (t)} "sind linear unabhängig in" RR^n $
#endproof

= Aufgabenteil iv
Da $cal(D)$ und $RR^n$ beide Vektorräume über $RR$ sind, folgt die Äquivalenz lineare Unabhängigkeit über $cal(D)$ per Definition der linearen Unabhängigkeit direkt aus der linearen Unabhängigkeit über $RR^n$. Da die Bedingungen in Aufgabenteil (iii) äquivalent sind, folgt die lineare Unabhängigkeit über $cal(D)$ auch direkt aus der linearen Unabhängigkeit der Vektoren über $RR^n$. #endproof

= Aufgabenteil v
Diesen Aufgabenteil haben wir schon vollständig in Übung 3 bewiesen :)

Wir betrachten nun $y(0)$:
$ y(0)=sum_(i=1)^n alpha_i e^(lambda_i 0) v_i=sum_(i=1)^n alpha_i v_i=alpha_1 v_1+alpha_2 v_2+dots+alpha_n v_n=y_0 checkmark $

Wir haben ferner auf Übungsblatt IV, Aufgabe 1b gezeigt, dass $y(t)=e^(A t) y_0$ die einzige Lösung der Gleichung $dot(y)(t)=A y(t)$ unter der Einschränkung $y(0)=y_0$ ist. #endproof

