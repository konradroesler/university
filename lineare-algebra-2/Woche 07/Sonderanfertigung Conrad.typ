#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Widerlegungsidee zur Aufgabe],
  author: [Conrad Chisolm],
  module-name: [Lineare Algebra   II\*],
  sheet-number: 7,
  problem-number: 3,
  doc
)

#text(fill: blue,[Version 1.4 vom 30. Mai 2024, 12:00])
= Teilaufgabe i)

#text(fill:red,[Achtung: $lambda$ ist ein (fast) beliebiges Element aus $CC$ und hat nichts mit Eigenwerten o.Ä. zu tun!])

Wir nehmen an, dass die folgende Formel mit $v,w in CC^n$ gilt:
$ ip(v,w) =w^H A v $ 

Dann gilt nach Walther'scher Definition der Sesquilinearform für ein $lambda in CC$ mit $Im(lambda) eq.not 0$ ("Imaginärteil von Lambda ist ungleich Null") und $v,w eq.not 0$:
$ overline(lambda) (w^H A v)=overline(lambda) ip(v,w) = ip(v,lambda w) =(lambda w)^H A v =overline(lambda) (w^T A v) $
Da $v,w eq.not 0$ gilt, ist $ip(v,w) eq.not 0$ und somit auch $v^T A w eq.not 0$.

#text(fill:red,[Jetzt funktioniert alles])

/*
Es folgt daher, dass gelten muss:
$ overline(lambda)=lambda  $
Dies widerspricht der Annahme, dass $Im(lambda) eq.not 0$ gilt.

Folglich scheint die Verallgemeinerung der reellen Formel aus dem Liesen/Mehrmann auf komplexe Vektorräume  unzulässig zu sein :/

/*
= Teilaufgabe ii)

Wir konstruieren ein Gegenbeispiel, um zu zeigen, dass die gdw-Aussage nicht gilt. Vermutlich müsste $f$ näher spezifiziert werden...

== Konstruktion eines Gegenbeispiels
Sei $f=I d_x$ die Identitätsabbilung, da diese in $L(V,V)$ liegt. 

Sei $KK=RR$ und $v:=vec(v_1,v_2,dots,v_n) in RR^n$ beliebig. 

Sei die Matrix $A$ definiert durch die Einträge folgenden Einträge definiert:
$ (a_(i j))=cases(1 ",wenn" i=j=1 ,delta_(i,i+1) ",sonst") $

Die Matrix $A$ hat Determinante Null (da die n-te Zeile nur aus Nullen besteht) und ist daher nicht invertierbar und somit nicht Element von $G L_n (RR)$. 

Es gilt:
$ A v=mat(1,1,0,dots,0;0,0,1,dots,0;dots.v,dots.v,dots.v,dots.down,dots.v;0,0,0,dots,1;0,0,0,dots,0) vec(v_1,v_2,dots.v,v_(n-1),v_n)=vec(v_1+v_2,v_3,dots.v,v_n,0) $

== Beweis der Bilinearität
Nicht ausgeartet in der ersten Variable:
$ beta(v,f)=0 #h(5mm) forall f in (K^n)^* ==>f(A v)=0 #h(5mm) forall f in (K^n)^*  $
#text(fill:red,[Hmmm, mein Gegenbeispiel funktioniert nicht :)])
*/