#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 6,
  problem-number: 3,
  doc
)

= Teilaufgabe i
Sei $1 <= j<= m-1$. Dann gilt per Definition 2.20: $ cal(K)_(j) (f,v)="Span"{v,f(v),...,f^(j-1)(v)} #h(1cm) cal(K)_(j+1) (f,v)="Span"{v,f(v),...,f^(j-1)(v),f^(j) (v)}  $

Per Voraussetzung gilt $j<m$. Nach Definition 2.19 sind die $j$ Vektoren in $cal(K)_(j) (f,v)$ sowie die $j+1$ Vektoren in $cal(K)_(j+1) (f,v)$ jeweils linear unabhängig. Somit gilt 
$ dim(cal(K)_(j) (f,v))<dim(cal(K)_(j+1) (f,v)) $
Nach Lemma 3.31 aus der Linearen Algebra und Analytischen Geometrie $I^*$ bei Prof. Walther folgt, dass gilt:
$ cal(K)_(j) (f,v) subset.neq cal(K)_(j+1) (f,v) #h(5mm) forall j in {1, dots m-1} #h(5mm) checkmark $

Somit müssen wir nur noch zeigen, dass $cal(K)_(m) (f,v) = cal(K)_(m+1) (f,v)$ gilt.
Per Definition 2.20 gilt: $ cal(K)_(m) (f,v)="Span"{v,f(v),...,f^(m-1)(v)} #h(1cm) cal(K)_(m+1) (f,v)="Span"{v,f(v),...,f^(m-1)(v),f^(m) (v)}  $

Nach Definition 2.19 sind die $m$ Vektoren in $cal(K)_(m) (f,v)$ linear unabhängig, während die $m+1$ Vektoren in $cal(K)_(m+1) (f,v)$ linear abhängig sind. Es folgt:
$ f^m (v)=sum_(i=0)^(m-1) lambda_i f^i (v) $
Somit folgt, dass gilt:
$ cal(K)_(m+1) (f,v)="Span"{v,f(v),...,f^(m-1)(v),f^(m) (v)}="Span"{v,f(v),...,f^(m-1)(v)}=cal(K)_m (f,v) #h(5mm) checkmark $
Insgesamt folgt somit die Aussage:
$cal(K)_1 (f,v) subset.neq cal(K)_2 (f,v) subset.neq dots subset.neq cal(K)_m (f,v)=cal(K)_(m+1) (f,v)$ #endproof

= Teilaufgabe ii
Sei $U$ ein Unterraum von $V$. Da $U$ ein Unterraum ist, gilt per Unterraumaxiome (Lemma 2.32 aus der Linearen Algebra und Analytischen Geometrie $I^*$ bei Prof. Walther) für alle $u,w in U, lambda in K: u+lambda w in U$. Somit folgt:
 Wir beweisen die Hin- und Rückrichtungen seperat:

== Hinrichtung
$ forall u in U: f(u) in U => f(u)-lambda "Id"(u)=f(u)-lambda u=f(u)+(-lambda) u in U ==> g(u) in U $

== Rückrichtung
$ g(u) in U => g(u)+lambda u in U => f(u)-lambda "Id"(u)+lambda u in U => f(u)-lambda u+lambda u in U => f(u) in U $

== Zusammenfassung
Da Hin- und Rückrichtung beide direkt aus den Unterraumaxiomen folgen, ist ein Unterraum von $V$ genau dann f-invariant, wenn er g-invariant ist. #endproof

= Teilaufgabe iii
Falls $v$ der Nullvektor ist, gilt $f(v)=0=0-lambda 0=f(v)-lambda "Id"(v)=g(v)$ und es folgt mit der Linearität, dass die Krylov-Räume von $f$ und $g$ gleich sind. Daher soll $v eq.not 0$ gelten.

Wir zeigen über vollständige Induktion über $d$, dass die Krylov-Räume von $f$ und $g$ stets die gleichen Elemente beinhalten:

== Induktionsanfang

Sei $d=0$. Dann gilt $cal(K)_0 (f, v)={v}=cal(K)_0 (g,v)$ $checkmark$

== Induktionsschritt: $(d-1) -> d$
Per Induktionsvoraussetzung gelte $cal(K)_(d-1) (f,v)=cal(K)_(d-1) (g,v)$. Nun wollen wir per doppelter Inklusion (Teilmengenbeziehungen) beweisen, dass $cal(K)_(d) (f,v)=cal(K)_(d) (g,v)$ gilt.

=== $cal(K)_(d) (f,v) supset.eq cal(K)_(d) (g,v)$
Wir zeigen, dass $g^(d-1) in cal(K)_(d-1) (f,v)$ gilt, da hieraus in Kombination mit der Induktionsvoraussetzung die Inklusion folgt:
$ g^(d-1)=g(g^(d-2))=g(sum_(i=0)^(d-2) xi_i g^i (v))underbrace(=,"IV")g(sum_(i=0)^(d-2) mu_i f^i (v)) underbrace(=,"Def") f(sum_(i=0)^(d-2) mu_i f^i (v))-lambda (sum_(i=0)^(d-2) mu_i f^i (v)) $
$ =-lambda mu_0 f^(0) (v)+ sum_(i=1)^(d-2) ((mu_(i-1)-lambda mu_i) f^i (v) )+mu_(d-2) f^(d-1) (v) in cal(K)_(d) (f,v) $
Hieraus folgt, dass gilt: $g^(d-1) in cal(K)_(d) (f,v)$. Somit ist (in Verbindung mit der Induktionsannahme) jeder Basisvektor von $cal(K)_(d) (g,v)$ Element von $cal(K)_(d) (f,v)$. Es folgt somit, dass gilt: $ cal(K)_(d) (f,v) supset.eq cal(K)_(d) (g,v) #h(5mm) checkmark $

=== $cal(K)_(d) (f,v) subset.eq cal(K)_(d) (g,v)$
Sei $w in cal(K)_(d) (f,v)$. Dann gilt per Induktionsvoraussetzung:
$ w= sum_(i=0)^(d-1) mu_i f^i (v) $
$ =sum_(i=0)^(d-2) mu_i f^i (v)+mu_(d-1) f^(d-1) (v)+ mu_(d-1)/mu_(d-2) (lambda mu_(0) v-lambda mu_(0) v+ sum_(i=1)^(d-2) ((mu_(i-1)-lambda mu_i) f^i (v) )- sum_(i=1)^(d-2) ((mu_(i-1)-lambda mu_i) f^i (v) )) $ 
$ = mu_(d-1)/mu_(d-2) (-lambda mu_0 f^(0) (v)+ sum_(i=1)^(d-2) ((mu_(i-1)-lambda mu_i) f^i (v) )+mu_(d-2) f^(d-1) (v))+((lambda+1) mu_0 v)+sum_(i=1)^(d-2) (mu_i-(mu_(i-1)-lambda mu_i)) f^i (v) $
$ = underbrace(mu_(d_1)/mu_(d-2) g^(d-1), in cal(K)_(d) (g,v))+ underbrace((lambda+1)mu_0 v, in cal(K)_(d) (g,v))+underbrace(sum_(i=1)^(d-2) (mu_i-(mu_(i-1)-lambda mu_i)) f^i (v),"Gemäß IV Element von" cal(K)_(d-1) (g,v)subset cal(K)_(d) (g,v))  in cal(K)_(d) (g,v) $ 
Somit haben wir gezeigt, dass jedes beliebiges $w in  cal(K)_(d) (f,v)$ auch Element von $cal(K)_(d) (g,v)$ ist. Hieraus folgt direkt die Inklusion, die wir zeigen wollen. $checkmark$

=== Ende des Induktionsschrittes
Da die doppelte Inklusion gilt, gilt auch $cal(K)_(d) (g,v)=cal(K)_(d) (f,v)$, wenn $cal(K)_(d-1) (g,v)=cal(K)_(d-1) (f,v)$ voraussgesetzt werden kann. Dank der vollständigen Induktion über $d$ sowie dem erfolgreichen Induktionsanfang folgt damit nun die Aussage, dass gilt:
$ cal(K)_(d) (f,v)=cal(K)_(d) (g,v) #h(5mm) forall d in NN $ #endproof

== Ein Kommentar zum Grad
Da die beiden Krylov-Räume stets die gleichen Elemente beinhalten, haben sie auch eine gemeinsame Basis. Somit sind die Mengen ${v,f(v),dots,f^d (v)}$ genau dann linear unabhängig, wenn ${v,g(v),dots,g^d (v)}$ linear unabhängig ist. Mit Definition 2.19 folgt, dass $f$ und $g$ den gleichen Grad haben. #endproof

