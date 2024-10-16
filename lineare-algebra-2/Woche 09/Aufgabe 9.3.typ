#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 9,
  problem-number: 3,
  doc
)

= Teilaufgabe i

"$subset.eq$": Sei $g in im(f^*)$, es gilt
$
g in im(f^*) ==> exists h in V^*: f^*(h) = h circ f =: g \
==> forall v in ker(f): g(v) = (h circ f)(v) = h(f(v)) = h(0) = 0 \
==> g in ker(f)^0
$

"$supset.eq$": Sei $n := dim(V)$, $B^'$ eine Basis von $ker(f)$ und $B = {v_1 ,..., v_n}$ eine zu einer Basis von $V$ ergänzte Basis. Sei $g in ker(f)^0$, es gilt
$
g in ker(f)^0 ==> forall v in ker(f): g(v) = 0 \
$
Genauer gilt für alle $v in ker(f)$
$
g(v) = sum_(i = 1)^n lambda_i g(v_i) = sum_(i, j = 1)^n lambda_i mu_j v_j^* (v_i)
$

Wir definieren $h in W^*$, so dass $g = f^*(h) = h circ f$ gilt. Da $g in ker(f)^0$, muss $mu_j = 0$ für alle $v_j in B'$ gelten. // #text(fill: red,[Die nächste Zeile ist  sehr random mit deiner Basis der dualen Abbildung... und wer oder was sind lambda und mu?])
Für $mu_j$ mit $v_j in.not B'$ ist $mu_j$ beliebig. 
$
==> exists h in W^*: g = h circ f ==> g in im(f^*)
$
// #text(fill: red,[Kann man auch die Funktion von $h$ angeben?]) ich leider heute nicht mehr

= Teilaufgabe ii

"$subset.eq$": Sei $h in ker(f^*)$, es gilt
$
h in ker(f^*) ==> h circ f = 0 ==> forall w in V: (h circ f)(w) = 0 \
==> (forall w in im(f) => h(w) = 0) ==> h in im(f)^0
$

"$supset.eq$": Sei $h in im(f)^0$, es gilt 
$
h in im(f)^0 ==> forall w in im(f): h(w) = 0 \ ==> forall v in V: h(f(v)) = cases(0", falls" f(v) != 0"," f(v) in im(f),0", falls" f(v) = 0) \
==> (h circ f)(v) = 0 ==> f(h^*) = 0
$

= Teilaufgabe iii
$
ip(f(v),w)_W=Psi_W circ f(v)=f^* circ Psi_W (w)=Psi_V circ Psi_V^(-1) circ f^* circ Psi_W (w) 
$
$
=Psi_V circ (Psi_V^(-1) circ f^* circ Psi_W (w))=Psi_V circ f^"ad" (w)=ip(f^"ad" (w),v)_V=ip(v,f^"ad" (w))_V 
$

/*
Es gilt
$
ip(f(v), w)_W &= ip(v, f^"ad" (w))_V #text(fill:red,[Dies ist z.z.]) \
(Psi_W (v))(f(v)) &= (Psi_V (f^"ad" (w))(v)) \
&= (Psi_V ((Psi_V^(-1) circ f^* circ Psi_W)(w)))(v) \
&= ((Psi_V circ Psi_V^(-1) circ f^* circ Psi_W)(w))(v) \
&= ((f^* circ Psi_W)(w))(v) \
&= (f^* circ Psi_W (w))(v) \
&= (Psi_W (w) circ f)(v) \
&checkmark
$
*/

/*
#text(fill:blue,[Alternativer Notationsvorschlag:
$
(Psi_W (w) circ f(v)) &= (f^* circ Psi_W (w)) \
&= ((f^* circ Psi_W)(w)) \
&= ((Psi_V circ Psi_V^(-1) circ f^* circ Psi_W)(w)) \
&= (Psi_V ((Psi_V^(-1) circ f^* circ Psi_W)(w))) \
 &= (Psi_V (f^"ad" (w))) \
& \

ip(f(v), w)_W &= ip(v, f^"ad" (w))_V \


&checkmark
$

])*/

= Teilaufgabe iv

"$==>$": Sei $v in im(f^"ad")$
$
x in im(f^"ad") ==> exists y in W: f^"ad" (y) = x \
==> forall v' in ker(f)^bot: ip(x, v')_V = ip(f^"ad" (y), v')_V = ip(v', f^"ad" (y))_V \
= ip(f(v'), y)_W = ip(0, y)_W = 0 \
==> x in ker(f)^bot
$

"$<==$": 
Beweis per Kontraposition:
$
x in.not im(f^"ad") ==> forall y in W: f^"ad" (y) eq.not x \
==> forall v' in ker(f)^bot: ip(x, v')_V eq.not ip(f^"ad" (y), v')_V = ip(v', f^"ad" (y))_V \
= ip(f(v'), y)_W = ip(0, y)_W = 0 \
==> ip(x,v')_V eq.not 0 \
==> x in.not ker(f)^bot
$

= Teilaufgabe v

"$==>$": Sei $y in ker(f^"ad")$
$
forall w' in im(f): exists v' in V: ip(y, w')_W = ip(y, f(v'))_W = ip(f(v'), y)_W \
= ip(v', f^"ad" (y))_V = ip(v', 0)_V = 0  \
==> y in im(f)^bot
$

"$<==$": Beweis per Kontraposition:
$ y in.not ker(f^"ad") ==>
exists w' in im(f): exists v' in V: ip(y, w')_W = ip(y, f(v'))_W \
= ip(f(v'), y)_W 
= ip(v', f^"ad" (y))_V eq.not ip(v', 0)_V = 0  \
==> ip(y,w') eq.not 0\
==> y in.not im(f)^bot
$

/*
= Conrads Spinnereien
Zu zeigen:

Für zwei endlichdimensionale $RR$-Vektorräume $X$ und $Y$ mit einer Abbildung $f in L(X,Y)$ sowie ihrer eindeutigen zugehörigen adjungierten Abbildung $f^"ad" in L(Y,X)$ gilt:
$ X=ker(f)+im(f^"ad") $

#bold("Beweis"): Sei $x in X$. 
Gilt $x in im(f^"ad")$, so ist die Aussage bereits bewiesen. Nehmen wir also an, dass gilt $x in.not im(f^"ad")$. Dann gilt:
$ exists.not y in Y: f^"ad" (y)=x $
$ ==> forall y in Y: f^"ad" (y) eq.not x $
$ ==> forall y in Y: Psi^(-1)_X circ f^* circ Psi_Y (y) eq.not x $
$ ==> forall y in Y: f^* circ Psi_Y (y) eq.not Psi_X (x) $
$ ==> forall x in X: ip(dot,f(x))_Y eq.not ip(dot,x)_X $


/*
Gilt $f(x)=0$, so folgt $x in ker(f)$ und die Aussage ist bewiesen. Daher gelte o.B.d.A. $x in.not ker(f)$, d.h. $f(x) eq.not 0_Y$.

Dann gilt, da aus $x in.not ker(f)$ auch $x eq.not 0$ folgt:
$ 0<ip(f(x),f(x))_Y=ip(x,f^"ad" (f(x)))_X=ip(x,Psi^(-1)_X circ f^* circ Psi_Y circ f(x))_X $
$ =ip(x,Psi_X^(-1) circ Psi_Y circ f circ f(x)) $
Hieraus folgt, dass gilt:
$ f^"ad" (f(x)) eq.not 0 ==> exists f(x) in Y: f^"ad" (f(x)) in X  $
