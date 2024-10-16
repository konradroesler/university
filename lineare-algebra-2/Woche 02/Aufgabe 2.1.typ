#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 2,
  problem-number: 1,
  doc
)

#set heading(numbering: "i)")

=

Sei $v in V$ es gilt $(F circ G)(v) = lambda v$ und $G(v) != 0$. Es soll folgen: $(G circ F)(G(v)) = lambda G(v)$

Beweis:
$
(F circ G)(v) = lambda v ==> G((F circ G)(v)) = G(lambda v) \ ==> (G circ F circ G)(v) = lambda G(v) ==> (G circ F)(G(v)) = lambda G(v)
$
#endproof

=

Es gilt $dim(V) = n < oo$. Es gibt dann nur endlich viele Eigenwerte für $F circ G$ und $G circ F$. Für jeden Eigenwert $lambda $ von $F circ G$ soll gelten, dass $lambda$ auch Eigenwert von $G circ F$ ist. Weitherhin soll für jeden Eigenwert $mu$ von $G circ F$ gelten, dass $mu$ auch Eigenwert von $F circ G$ ist.

Sei $lambda$ Eigenwert von $F circ G$, dann gilt:
$
(F circ G)(v) = lambda v ==> G((F circ G)(v)) = G(lambda v) \ ==> (G circ F circ G)(v) = lambda G(v) ==> (G circ F)(G(v)) = lambda G(v)
$
$==>$ $lambda$ ist Eigenwert von $G circ F$. 

Sei $mu$ Eigenwert von $G circ F$, dann gilt:
$
(G circ F)(v) = mu v ==> F((G circ F)(v)) = F(mu v) \ ==> (F circ G circ F)(v) = mu F(v) ==> (F circ G)(F(v)) = mu F(v)
$
$==>$ $lambda$ ist Eigenwert von $F circ G$.

$lambda in K$ ist somit genau dann Eigenwert von $F circ G$, wenn $lambda$ auch Eigenwert von $G circ F$ ist.
#endproof

=

Sei K ein Körper und $f: K[t] -> K[t], p |-> t p$ ein Endomorphismus. 
$f$ ist ein Endomorphismus, da gilt: $ forall sum_(i=0)^infinity a_i t^i ,sum_(j=0)^infinity b_j t^j in K[t] forall lambda,mu in K:\ f(lambda sum_(i=0)^infinity a_i t^i+mu sum_(j=0)^infinity b_j t^j)=lambda sum_(i=0)^infinity a_i t^(i+1)+mu sum_(j=0)^infinity b_j t^(j+1)=lambda f(sum_(i=0)^infinity a_i t^i)+mu f(sum_(j=0)^infinity b_j t^j) in K[t] $

Sei $g: K[t] -> K[t], p |-> p'$, wobei $p'$ die Ableitung von $p$ sei. Wie in Beispiel 1.3 in der Vorlesung gezeigt, ist $g in L(V,V)$. 

Es gilt:

$ f circ g(1 dot t^0)=f(0)=0 $
Folglich ist $lambda=0$ ein Eigenvektor von $f circ g$. Nun untersuchen wir, ob $lambda=0$ auch ein Eigenwert von $g circ f$ ist. In diesem Fall müsste gelten:

$ exists 0 eq.not p in K[t]: f circ g(p)=0 dot p=0 $
Diese Aussage kann nur wahr sein, wenn der Kern von $f$ mindestens ein vom Nullvektor verschiedenes Element enthält. Dies ist jedoch nicht der Fall, da $f$ injektiv ist:

Beweis: Seien $p,q in K[t]$ beliebig mit $f(p)=f(q)$. $==> p dot t= q dot t ==> p=q$. 

Folglich ist $f$ injektiv, damit der Kern nur aus dem Nullvektor bestehend und damit auch $lambda=0$ kein Eigenwert von $f circ g$. Somit haben $g circ f$ und $f circ g$ nicht die selben Eigenwerte. #endproof






