#set text(font: "New Computer Modern")
#align(right, text(size:12pt)[14.12.23])
#align(center, text(size:20pt)[Z5. $QQ$])
#align(center, "Fortsetzung und Abschluss Kapitel Z5")

noch zu Z5.2:
$
ZZ times attach(ZZ, tr: "*")
$
#figure(
  image("bilder/Z5.2.png", width: 60%),
)


=== Z5.3 Stz: Darstellung rationaler Zahlen als b-adische Brüche
$->$ siehe Kommentare im Skript

=== Z5.4 Stz: Cantorsche erste Diagonalverfahren

#underline(text()[$QQ$ ist abzählbar unendlich]) \

Zunächst zählen wir \
$
attach(QQ, tr: +) &= {x in QQ | x > 0} \
&= {n/m | n,m in attach(NN, tr: *)}
$

#figure(
  image("bilder/Z5.4.png", width: 50%)
)
#figure(
  image("bilder/Z5.4.2.png", width: 50%)
)

Abzählen gemäß dieser Abfolge, wobei wir die kürzbaren Brüche überspringen!

#figure(
  image("bilder/Z5.4.3.png", width: 80%)
)

$f$ ist eine Bijektion von $attach(NN, tr: *) arrow attach(QQ, tr: *)$. Wir fügen nun die Null vor der Eins ein. Hinter jeder Positiven rationalen Zahl ihr Negatives und zählen dann ab 0 statt ab Eins.

#figure(
  image("bilder/Z5.4.4.png", width: 80%)
)

Dies liefert $limits(f)^tilde$ als Bijektion.
$limits(f)^tilde: NN arrow QQ$
Also sind $QQ$ und $NN$ gleichmäßig. 
#align(right, $ballot$) \


#align(right, text(size:12pt)[14.12.23])
#align(center, text(size:20pt)[Z6. $RR$])
\
=== Z6.1 Def: Konvergenz von Folgen in $QQ$  (5.3)  
Sei $(a_n)_(n in NN)$ eine Folge in $QQ$. \
$(a_n)_(n in NN)$ heißt konvergent gegen ein $a in QQ$, falls gilt:
$
forall epsilon in attach(QQ, tr: +): exists N in NN text("so dass") forall n >= N space abs(a_n -a) < epsilon
$
Schreibweise: $limits(lim)_(n arrow infinity) a_n = a$. Falls $limits(lim)_(n arrow infinity) a_n = 0$, so heißt $(a_n)_(n in NN)$ #underline("Nullfolge").

=== Z6.2 Def: Cauchy-Folgen in $QQ$ (7.1)
Eine Folge $(a_n)_(n in NN)$ in $QQ$ heißt #underline("Cauchy-Folge"), wenn    
$
forall epsilon in attach(QQ, tr: +): exists N in NN text("so dass") forall n,m >= N: abs(a_n - a_m) < epsilon.
$

=== Z6.3 Bem

Seien $(a_n), (b_n)$ Cauchy-Folgen in $QQ ==> (a_n + b_n), (a_n dot b_n)$ sind auch Cauchy-Folgen in $QQ$. \

#underline("Bew"): $->$ Übung  

=== Z6.4 Bem

Sei $cal(C) = {(a_n)_(n in NN) | a_n in QQ, (a_n) text("Cauchy-Folge")}$, verwende nun $+$ und $dot$ aus Z6.3. Dann gilt:
$
(cal(C), + , dot) text("ist ein kommutativer Ring mit Eins")
$
#underline("Bew"): R1, R2, R3 in Z4.6 folgen sofort aus K1, K2, K3 in Z5.1 für $QQ$.\
Nullelement in $cal(C): (0)_(n in NN)$ \
Einselement in $cal(C): (1)_(n in NN)$ \
#align(right, $ballot$)
#text(fill: red)[Achtung!] $(cal(C), + , dot)$ ist kein Körper. \
Ist nämlich auch nur ein $a_k = 0$ in $(a_n)$, so existiert die Folge $(frac(1,a_n))$ nicht.

=== Z6.5 Def: Ideal
Sei $(R, +, dot)$. \ $I subset R$ heißt Ideal, wenn gilt   
$
a)& wide (I, +) text("ist Untergruppe der Gruppe") (R, +) \
b)& wide a in R text("und") b in I space ==> space a dot b in I. 
$
#underline("Bem"): $space$ a) ist äquivalent zu $I != emptyset and (a,b in I ==> a-b in I)$

=== Z6.6 Def 
$
a)& wide text("Cauchy-Nullfolgen"): Omega:= {(c_n) in cal(C) | lim_(n arrow infinity) c_n = 0} \
b)& wide text("Def einer Relation"): (a_n) tilde (a'_n) :<==> (a_n -a'_n) in Omega. space 
$
D.h. die Differenzfolge ist eine Nullfolge.

=== Z6.7 Bem
$Omega subset cal(C)$ ist ein Ideal. \
#underline("Bew"): \
zz. Z6.5 a) und Z6.5 b): \

a) $Omega != emptyset$ ist klar (Nullfolge ist drin) \
Seien also $(a_n), (b_n) in Omega$ und sei $epsilon in attach(QQ, tr:+)$ gegeben. \
$==> exists N in NN text("mit") forall n >= N: (abs(a_n) < frac(epsilon,2) +frac(epsilon, 2) text("und") abs(b_n) < frac(epsilon, 2))$ \
$abs(a_n -b_n) <= abs(a_n) + abs(b_n) < frac(epsilon, 2) + frac(epsilon, 2) = epsilon wide checkmark$  \

b) Seien also $(a_n) in cal(C)$ und $(b_n) in Omega$. \
$(a_n)$ Cauchy-Folge $==> (a_n)$ beschränkt. $(*)$ \
Beweis von $(*)$. (Stz 5.5 darf nicht verwendet werden.) \
$(*)$ bedeutet $exists M in QQ: forall n in NN: abs(a_n) <= M.$ \
Sei nun $epsilon in attach(QQ, tr: +) ==> exists N in NN$ sodass $forall n >= N: abs(b_n) < frac(epsilon, M)$ (denn $(b_n) in Omega$). \
$==> abs(a_n dot b_n) = abs(a_n) dot abs(b_n)< M dot frac(epsilon, M) = epsilon$ \
$==> (a_n dot b_n) in Omega$ \

=== Z6.8 Bem   

$a)& wide epsilon text("aus Z6.6 b ist ÄR")$ \
$b)& wide text("Die ÄK zu") tilde text("sind"):$ 
$
hat((a_n)) &:= {(a'_n) in cal(C) | (a'_n) tilde (a_n)} \
&= {(a'_n) in cal(C) | (a'_n -a_n) in Omega} \
&= {(a_n + c_n) in cal(C) | c_n in Omega} \
&=: (a_n) + Omega
$
#underline("Bem"): \ a) symmetrisch + reflexiv sind #underline("trivial"), transitiv folgt (fast) sofort aus Z6.7 a). \ b) wie immer bei ÄK.

=== Z6.9 Def: Definition von  $RR$

$
RR := {hat((a_n)) = (a_n) + Omega | (a_n) in cal(C)} 
$
D.h. jedes $x in RR$ ist definiert als #underline("ÄK rationaler Cauchy-Folgen").
#align(right, "15.12.23")
#underline("Fortsetzung und Abschluss Z6") \

=== Z6.10 Def + Bem: Inklusion $QQ subset RR$

$
phi: QQ arrow RR, a arrow.bar phi(a) := (a)_(n in NN) + Omega text("ist injektiv.")
$
#underline("Abkürzende Notation"): $forall a in QQ text("sei") hat(a) = hat((a)) = phi(a)$ \

#underline("Bew"): $a,b in QQ text("mit") a != b space ==> space (a-b)_(n in NN) text("keine Nullfolge") space ==> space phi(c) != phi(b), text("auch geschrieben als") hat(a) != hat(b)$
#align(right , $ballot$)

=== Z6.11 Stz: Ausdehnung von + und $dot$ in $QQ$ auf $plus.big$ und $dot.big$ in $RR$

$
((a_n)+Omega) plus.big ((b_n) + Omega) &:= (a_n + b_n) + Omega \
((a_n)+Omega) dot.big ((b_n) + Omega) &:= (a_n dot b_n) + Omega
$
Dann gilt: \
#align(center, text()[#underline(text()[$plus.big$ und $dot.big$ sind wohldefiniert]), und #underline(text()[$RR$ ist ein Körper])]) \
#underline("Bem"): Ring-Homomorphismus: $space phi: R arrow R'$ \
$forall a,b in RR, phi(a+b) = phi(a) + phi(b), phi(a dot b) = phi(a) dot phi(b)$ \
Nun gilt: \
$phi: QQ arrow RR$ ist ein Ring-Homomorphimus. \

#underline("Bew"): zz: $plus.big$ und $dot.big$ hängen nicht von Repräsentaten ab: \

$(a_n) tilde (a'_n), (b_n) tilde (b'_n)$ \
Da $Omega subset cal(C)$ ein Ideal ist, gilt: \
$
(a_n + b_n) - (a'_n + b'_n) &= (a_n -a'_n) +(b_n - b'_n) in Omega \
(a_n dot b_n) - (a'_n dot b'_n) &= (a_n dot b_n - a'_n dot b'_n) \
&= (b'_n) dot (a_n - a'_n) + (a_n) dot (b_n - b'_n) in Omega  \
&checkmark
$
Noch zz: $RR$ ist ein Körper mit $hat(o)$ als Null und $hat(i)$ als Eins. \

Die Ringeigenschaften übertragen sich sofort von $cal(C)$ auf $RR$. \

Ein inverses Element existiert jetzt: \
Sei $a = (a_n) + Omega in RR text("mit") (a_n) in cal(C) text("aber") (a_n) in.not Omega$. \
zz: $exists a^(-1) = (b_n) + Omega, text("also")$ \
$((a_n) + Omega) dot.big((b_n) + Omega) = (1) + Omega = hat(i)$, also \
$(a_n dot b_n -1) in Omega$ \
Bew hierfür: \
$(a_n) != Omega space ==> space exists N in NN text("und") 0 < M in QQ text("so dass") forall n >= N: (a_n) >= M$ \
Sei $b_n := cases(1  &n <N, a_n^(-1) space  &n>=N)$ \
$limits(==>)^text("Ü9") (b_n) text("Cauchy-Folge in") QQ, text("also") (b_n) in cal(C) space ==> space (a_n dot b_n)_(n >= N) = (1)_(n >= N) space ==> space (a_n dot b_n -1) in Omega checkmark$ \
Die Aussage, dass $phi: QQ arrow RR$ ein Ring-Homomorphismus ist prüft man leicht nach. $checkmark$

=== Z6.12 Def + Stz: Archimedische Anordnung von $RR$

Sei $x = (a_n) + Omega in RR$ \

$x > hat(0) :<==> exists a in QQ text("mit") a > 0 text("und") exists N in NN, text("so dass") forall n >= N: a_n >= a$

$==>$ Dies liefert eine archimedische Anordnung. \
zz: O1, O2, O3 (Anordnungsaxiome) gelten $->$ Übung.  \

#underline("Archimedische Axiom A"): (4.12) \

$forall x,y in RR text("mit") x > hat(0), y > hat(0) space exists n in NN text("mit") n dot hat(x) > y$ \
Sei also $x := (a_n) + Omega, y := (b_n) + Omega in RR$ \
MitDef $x > hat(0)$ folgt ($arrow$ Übung)\
$exists a in QQ text("so dass") x >= hat(a) > hat(0)$ \
Mit Z6.7b) (d.h Cauchy-Folgen sind beschränkt) folgt weiter ($arrow$ Übung) \
$
exists b in QQ: hat(b) >= y > hat(0)
$
Nun ist $QQ$ archimedisch angeordnet. Daher 
$
exists n in NN: n dot a > b limits(==>)^text(...) n dot x >= n dot hat(a) > hat(b) >= y 
$
#align(right, $ballot$)
#underline("Def"): wie in 4.8, #underline("Absolutbetrag") $abs(x)$ auf $RR$. \
$
abs(x) := cases(x &text("für") x >= hat(0), -x &text("für") x < hat(0))
$
Noch zz: Das Vollständigkeitsaxiom!

=== Z6.13 Bem

Sei  $x = (a_n) + Omega in RR$ (mit $a_n in QQ$). Dann gilt: \
$
forall space epsilon in attach(QQ, tr:+) space exists space N in NN, text("so dass") forall n >= N: abs(a_n) <= epsilon/2 \
==> abs(x) < hat(epsilon)
$
#underline("Bew"): \
Aus Def von $abs(x): abs(x) = (abs(a_n)) + Omega$. Für $n >= N$ gilt:
$
&abs(a_n) <= epsilon/2 ==> -abs(a_n) >= -epsilon/2 ==> epsilon - abs(a_n) >= epsilon/2 \
&limits(==>)^text("Z6.12") hat(epsilon) - abs(x) > hat(0) ==> abs(x) < hat(epsilon)
$
#underline("Kom"): \
Sei $(x_n)_(n in NN)$ eine Folge in $RR$. \
$(x_n)_(n in NN)$ mit $x_n in RR$ heißt konvergent gegen $x in RR$, falls gilt:
$
forall epsilon in attach(RR, tr: +) space exists space N in NN, text("so dass") forall n >= N: abs(x_n - x) < epsilon
$
Schreibweise: $limits(lim)_(n arrow infinity) x_n = x$

=== Z6.14 Stz: $QQ$ liegt dicht in $RR$
$
x = (a_n)_(n in NN) + Omega in RR space ==> space x &= lim_(n arrow infinity) ((a_n)_(k in NN) + Omega) \
&= lim_(n arrow infinity) hat(a_n)
$
#underline("Bew"): \
Sei $epsilon in attach(RR, tr: +) space limits(==>)^text("wg Z6.12") space exists space epsilon' in attach(QQ, tr: +), text("so dass") hat(0) < hat(epsilon') < epsilon$. \
Daher genügt es zz (wir nennen $epsilon'$ jetzt wieder $epsilon$) \
$(*) forall epsilon in attach(QQ, tr: +) space exists space N in NN, text("so dass") forall n >= N: abs(hat(a_n) - x) < hat(epsilon)$. \
Nun gilt $(a_n) in cal(C)$, also per \"$phi$\" Cauchy-Folge in $RR$. \
Daher: \
$
forall epsilon in attach(QQ, tr: +) space exists space N in NN, text("so dass") forall n,m >= N: abs(a_n - a_m) <= epsilon/2
$ 
bzw in $RR: abs(hat(a_n)- hat(a_m)) <= hat(epsilon)/2$ \
Nach der Def der Diff. reeller Zahen (als ÄK von Folgen) gilt mit $b_n := a_N - a_n$, dass \
$hat(a_n) - x = (b_n)_(n in NN) + Omega$ \
Aus $b_N = 0$ folgt dass \ 
$
abs(b_n) = abs(b_n - b_N) = abs(a_n - a_N) <= epsilon/2 ==> (*)
$

=== Z6.15 Stz

#underline(text()[$RR$ ist vollständig.])

#underline("Bew"): \

zz: Jede Cauchy-Folge $(x_n)$ in $RR$ konvergiert gegen ein $x in RR: limits(lim)_(n arrow infinity) x_n = x$. \

Nach Z6.14 ist jedes $x_n$ Grenzwert einer rationalen Folge, daher: 
$
forall x_n in RR space exists space a_n in QQ, text("so dass") forall n in attach(NN, tr:*): abs(x_n - hat(a_n)) < hat(1 / n).
$
Betrachte nun $(hat(a_n))_(n in NN)$ in $RR$, also die \"#underline("Diagonalfolge")\". \
zz: 
$
&alpha) wide hat((a_n)) text("ist Cauchy-Folge") \
&beta) wide x:= hat((a_n)) + Omega ==> x = limits(lim)_(n arrow infinity) x_n
$

#underline("Bew") $alpha$:
$
forall epsilon in attach(QQ, tr: +) space exists space N in attach(NN, tr: +) text("so dass") \
( forall n, m >= N: abs(x_n - x_m) <= hat(epsilon)/2 text("und") N >= 3/epsilon) ==> \
forall n,m >= N text("ist") \
abs(hat(a_n) - hat(a_m)) <= abs(x_n - hat(a_n)) + abs(x_n - x_m) + abs(x_m - hat(a_m)) \
< hat(1) / n + hat(epsilon)/2 + hat(1)/m \
<= hat(epsilon)/3 + hat(epsilon)/3 + hat(epsilon)/3 = epsilon space checkmark
$
#underline("Bew") $beta$: 
$
forall epsilon in attach(QQ, tr: +) space exists 
$

#text(size:16pt)[Zuende techen]



