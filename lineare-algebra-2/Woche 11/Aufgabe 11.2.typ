#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Analytische Geometrie  II\*],
  sheet-number: 11,
  problem-number: 2,
  doc
)

//#set text(fill: blue)

/*= #emoji.chicken Tutorium lohnt sich

== $f(M)$ ist affiner Unterraum

$f in A(V,V)$, zu $M$ ist affiner Unterraum von A(V). Mit 4.29 ist das Bild $f(M)$ ein affiner Unterraum von $A(V)$.

== gleiche Dimension

$f$ bijektiv $==>$ $f|_M: M -> f(M)$ ist eine Bijektion. $M, f(M)$ sind isomorph 

eine kleine lücke #emoji.hole

#box(stroke: 1pt + blue, inset: 0.5cm, radius: 10pt)[
  vielleicht so?

  Nach 4.11 ist $V'$ isomorph zu $M$ und $V''$ isomorph zu $f(M)$. Mit der Verknüpfung bijektiver Abbildungen folgt $#emoji.finger.b$
]

$==>$ die zugehörigen Vektorräume $V', V''$ sind isomorph $==>$ $"dim"(V') = "dim"(V'')$ $==>$ $"dim"(M) = "dim"(f(M))$.
#endproof

#set text(fill: black)

= Verschmelzung des Besten aus beiden Welten #emoji.globe*/

$M$ ist ein affiner Unterraum von $A(V)$.

Mit Lemma 4.29 und $f: A(V) -> A(V)$ ist $f(M)$ ein affiner Unterraum von $A(V)$. $checkmark$

Da $f$ bijektiv ist, ist auch $f|M: M -> f(M)$ bijektiv, d.h. $M$ und $f(M)$ sind isomorph. Mit Lemma 4.19 aus der Linearen Algebra und Analytischen Geometrie $I^*$ bei Prof. Walther folgt, dass gilt:
$ dim(M)=dim(f(M)) $
#endproof

Und da noch so unfassbar viel Platz auf dieser Seite ist:
#figure(
  image("Adlershof.JPEG", width: 65%),
  caption: [
    Ein Bus-Boot am S-Bahnhof Adlershof, 28. Juni 2024
  ],
)


/*= Neu
 Sei:
  - $U subset.eq V$ ein Untervektorraum von $V$
  - $f: A(V) -> A(V)$ eine affine Bijektion
  - $C:={v_1,dots,v_m}$ eine Basis von $U$
  - $B:={v_1,dots, v_n}$ eine ergänzte Basis von $V$ (diese Definition ist durch den Basisergänzungssatz gerechtfertigt)
  - $P_0 in A(V)$ ein beliebiger Punkt in $A(V)$
  - $S=P_0+sum_(i=1)^n lambda_i v_i in A(V) $ ein weiterer beliebiger Punkt in $A(V)$
  - $T=P_0+sum_(i=1)^n lambda_i v_i in A(V) $ ein weiterer beliebiger Punkt in $A(V)$

== Abschnitt
  Wir zeigen, dass die Menge $A:={arrow(f)(b)|b in B}$ eine weitere Basis von $V$ ist. 

  //In der Vorlesung hatten wir mittels kommutativen Diagrams gezeigt, dass $arrow(f)$ bijektiv ist, wenn $f$ bijektiv ist. Somit wissen wir, dass $im(f)=V$ und somit, dass es mit Lemma 3.30 aus der LinA I genügt zu zeigen, dass $arrow(f)(b)$ ein Erzeugendensystem ist. Es gilt:

  Mit Lemma 3.30 aus der LinA I genügt es zu zeigen, dass $arrow(f)(b)$ ein Erzeugendensystem ist.

= New
Sei $tilde(B):={u_1,dots,u_m}$ eine Basis des m-dimensionalen Unterraums $U$, welcher dem affinen Unterraum $M$ zugrunde liegt. Sei (per Basisergänzungssatz existent) $B:={u_1,dots,u_m,v_(m+1),dots,v_n}$ eine Basis des Vektorraums $V$.

Nun betrachten wir folgende Zwischenüberlegung:
#zwischproof[
  
  Sei:
  - $U subset.eq V$ ein Untervektorraum von $V$
  - $f: A(V) -> A(V)$ eine affine Bijektion
  - $C:={P_1,dots,P_m}$ eine Basis von $U$
  - $B:={P_1,dots, P_n}$ eine ergänzte Basis von $V$ (diese Definition ist durch den Basisergänzungssatz gerechtfertigt)
  - $P_0 in A(V)$ ein beliebiger Punkt in $A(V)$
  - $S=sum_(i=1)^n lambda_i P_i in A(V) $ ein weiterer beliebiger Punkt in $A(V)$
  - $T=sum_(i=1)^n lambda_i P_i in A(V) $ ein weiterer beliebiger Punkt in $A(V)$

  Wir zeigen, dass ${f(b)|b in B}$ eine Basis von $A(V)$ ist. 

  #italic[Beweis:] 

  Wir beweisen zunächst, dass $arrow(f)$ bijektiv ist.
  
  $arrow(f)$ ist injektiv, da gilt:
  
  Es gilt:
  $ arrow(f)_P_0 (arrow(P_0 S))=arrow(f(P_0) f(S))=arrow(f(P_0) f(sum_(i=1)^n lambda_i P_i))=sum_(i=1)^n lambda_i arrow(f(P_0) f(P_i)) $
  
  
 ]

Im Grunde folgt die Aussage nun direkt aus dieser Zwischenüberlegung


= Alt
Per Definition 4.28 ist $f: A(V) -> A(V)$ bijektiv und affin, d.h. $arrow(f): V -> V$ ist linear. 

Sei $tilde(B):={u_1,dots,u_m}$ eine Basis des m-dimensionalen Unterraums $U$, welcher dem affinen Unterraum $M$ zugrunde liegt. Sei (per Basisergänzungssatz existent) $B:={u_1,dots,u_m,v_(m+1),dots,v_n}$ eine Basis des Vektorraums $V$.

Per Lemma 4.10 aus der Linearen Algebra und Analytischen Geometrie $I^*$ bei Prof. Walther definiert $arrow(f)(b), b in B$ die lineare Abbildung $arrow(f)$ auf eindeutige Art und Weise.

Da $f$ bijektiv ist...



#v(100cm)
Nach Lemma 4.10 aus der 



Wir bilden eine Basis des $M$ zugrunde liegenden Unterraums $U$, die Menge ${u_1,dots, u_m}$, sodass man jeden Punkt $Q in M$ mit Stützvektor $P$ und $lambda_i in K$ gilt:
$ Q=P+sum_(i=1)^m lambda_i u_i $
Wir definieren ferner:
$ Q_i := P+u_i  #h(5mm) i in {1,dots, m} $
Nun gilt:

$ arrow(f)_P (arrow(P Q))=arrow(f)_P (sum_(i=1)^m lambda_i u_i)=sum_(i=1)^m lambda_i arrow(f)_P (u_i)=sum_(i=1)^m lambda_i arrow(f(P) f(Q_i)) $

Somit ist $arrow(f)_P (u_i)$ mit $i in {1,dots, m}$ eine m-dimensionale Basis der affinen Abbildung. 


