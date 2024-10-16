#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 4,
  problem-number: 3,
  doc
)

$
d (n, m) = abs(n-m)/(n m)
$

= Teilaufgabe a

Zu zeigen: $d$ ist eine Metrik 

#subhead[M1]

$
d(n, m) = 0 <==> abs(n-m) = 0 <==> n = m
$

#subhead[M2]

$
d(n, m) = abs(n-m)/(n m) = abs(m-n)/(m n) = d(m, n)
$

#subhead[M3]

$
d(n, k) = abs(n-k)/(n k) = abs(n m - m k)/(n m k) = abs(n m - n k + n k - m k)/(n m k) \
<= abs(n m - n k)/(n m k) + abs(n k - m k)/(n m k) = abs(m - k)/(m k) + abs(n - m)/(n m) = d(n, m) + d(m,k)
$

= Teilaufgabe b

Jeder Punkt $n in NN^\*$ ist isoliert.
$
d(n, n+1) = 1/(n^2+n)
$
Es gilt
$
d(n, n+k) < d(n, n+k+1) 
$
#italic[Beweis:]
$
&abs(n-n-k)/(n(n+k)) < abs(n-n-k-1)/(n(n+k+1)) \
<==> &k/(n(n+k))< (k+1)/(n(n+k+1)) \
<==> &k/(n+k) < (k+1)/(n+k+1) \
<==> &n k+k^2+k < n k + n + k^2+ k \
<==> &0 < n in NN^\*
$
Also gilt
$
d(n, n+k) > 1/(n^2+n+1)
$
$==>$ $n in NN^\*$ ist isoliert 

Wegen Symmetrie sind alle Fälle behandelt. Also ist jede Menge ${n}, n in NN^\*$ offen und somit auch jede Vereinigung aus einelementigen Mengen. Damit ist die Topologie die feinste Topologie $cal(P)(NN^\*)$. Dann ist auch $NN^\* without {n}$ offen. Also ist jede Menge ${n}$ auch abgeschlossen. Also sind alle Mengen $A subset.eq NN^\*$ offen und abgeschlossen.