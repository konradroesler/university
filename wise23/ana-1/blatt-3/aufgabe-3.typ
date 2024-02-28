#set document(title: "Blatt 3 Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")

#align(center, text("Aufgabe 3", size: 24pt, weight: 550))
#align(center, text("Konrad Rösler", size: 14pt))
#align(center, text(datetime.today().display("[day]. [month repr:long] [year]"), size: 14pt))

= Aufgabe a 
\
Die Reihe:
#align(center, $sum_(n = 1)^(infinity) frac(a_n, a_n + 1)$)

konvergiert nicht, wenn die Folge $b_n := frac(a_n , a_n + 1)$ keine Nullfolge ist. 

Wenn die Folge $b_n$ bestimmt divergiert, dann konvergiert die Folge gegen $1$ oder gegen $-1$. Somit würde die Reihe ebenfalls konvergieren. \
Alterniert die Folge zwischen zwei Werten, dann kann sie nur zwischen zwei positiven Werten alternieren, denn alle Glieder der Folge müssen positiv sein. Auch in diesem Fall würde die Reihe dann divergieren. Die Reihe konvergiert nur, wenn die Term der Reihe eine Nullfolge ist. Dies ist nur der Fall, wenn $a_n$ selbst eine Nullfolge ist. Da $a_n$ aber divergiert, also keine Nullfolge ist, kann auch der Term der Reihe keine Nullfolge sein. \

$sum_(n = 1)^(infinity) frac(a_n, a_n + 1)$ divergiert also.


= Aufgabe b 
\
Zu Zeigen: 
#align(center, $frac(a_(N+1), s_(N+1)) + ... + frac(a_(N+k), s_(N+k)) >= 1 - frac(s_(N), s_(N+k))$)

Beweis:  \

Wir schätzen alle Terme $frac(a_(N+1), s_(N+1)), dots, frac(a_(N+k-1), s_(N+k-1))$ nach unten mit $frac(a_(N+1), s_(N+k)), dots , frac(a_(N+k), s_(N+k))$ ab, denn da alle Reihenglieder $s_n > 0$ sind, ist $s_(N+K)$ größer als die anderen Terme und somit ist der Kehrwehrt kleiner.

Also
#align(center, $frac(a_(N+1), s_(N+1)) + ... + frac(a_(N+k), s_(N+k)) >= frac(a_(N+1), s_(N+k)) + ... + frac(a_(N+k), s_(N+k))$)

Diese Terme können wir zusammenfassen, da die Nenner gleich sind.

#align(center, $frac(a_(N+1), s_(N+k)) + ... + frac(a_(N+k), s_(N+k)) = frac((a_(N+1) + ... + a_(N+k)), s_(N+k))$)
Aus der Definition der Reihe folgt, dass wir die Terme im Zähler zusammenfassen können.
#align(center, $= frac(s_(N+k) - s_(N),s_(N+k))$)
#align(center, $= frac(s_(N+k), s_(N+k)) - frac(s_(N), s_(N+k))$)
#align(center, $= 1 - frac(s_(N), s_(N+k)) #h(5pt) checkmark$)

zweiter Teil:
\ 
Zu zeigen: 
#align(center, $sum_(n=0)^(infinity) frac(a_n, s_n) text("divergiert.")$)

Es gilt die oben gezeigte Ungleichung:\

Setzen wir in diese Ungleichung $k = 1$, dann erhlaten wir 
#align(center, $frac(a_(N+1), s_(N+1)) >= 1 - frac(s_N, s_(N+1))$)
Der rechte Teil der Ungleichung ist immer größer als 0, denn es gilt
#align(center, $a_0 + dots + a_N = s_N  < s_(N+1) = a_0 + dots + a_(N+1)$)
Daraus folgt:
#align(center, $frac(s_N, s_(N+1)) < 1 text("also") 1 - frac(s_N, s_(N+1)) > 0$)
Für ein beliebiges $N in NN$ können wir folgern
#align(center, $frac(a_(N+1), s_(N+1)) > 0$)
Da alle Reihenglieder entschieden größer als Null sind, divergiert die Reihe.

= Aufgabe c  
\
Zu zeigen: 
#align(center, $frac(a_n , s_n^2) <= frac(1, s_(n-1))-frac(1, s_n)$)
Beweis:
#align(center, $frac(1, s_(n-1))-frac(1, s_n)$)
#align(center, $= frac(s_n, s_(n-1) s_n)-frac(s_(n-1), s_n s_(n-1))$)
#align(center, $= frac(s_n - s_(n-1), s_(n-1) s_n)$)
#align(center, $= frac(a_n, s_(n-1) s_n)$)
Da alle Glieder der Folge größer als 0 sind ist wächst die Reihe $s_n$ mit jedem Gleid an.
#align(center, $> frac(a_n, s_(n) s_n)$)
#align(center, $= frac(a_n, a_n^2) #h(3pt) checkmark$)

zweiter Teil:
\
Wir können die oben gezeigte Ungleichugn nutzen um die Konvergenz der Reihe zu zeigen. \
Es gilt:
#align(center, $sum_(n=2)^(infinity) frac(a_n , s_n^2) <= sum_(n=2)^(infinity) frac(1, s_(n-1))-frac(1, s_n)$)

Wir bilden die Teleskopsumme.
#align(center, $sum_(n=2)^(m) frac(1, s_(n-1))-frac(1, s_n) = a_2 + dots + a_m$)
Ausgeschrieben erhalten wir:
#align(center, $sum_(n=2)^(m) frac(1, s_(n-1))-frac(1, s_n) = frac(1, s_1) - frac(1, s_2) + frac(1, s_2) - dots - frac(1, s_(m-1)) + frac(1, s_(m-1))- frac(1, s_m)$)
#align(center, $sum_(n=2)^(m) frac(1, s_(n-1))-frac(1, s_n) = frac(1, s_1) - frac(1, s_m)$)

Grenzwertbetrachtung:

Da die Reihe $s_m$ divergiert, erhalten wir für den Grenzwert für $m arrow infinity$.

#align(center, $x_m := sum_(n=2)^(m) frac(1, s_(n-1))-frac(1, s_n)$)
#align(center, $lim x_m = lim (frac(1, s_1) - frac(1, s_m))$)
#align(center, $= lim frac(1, s_1) - lim frac(1, s_m)$) 
#align(center, $= frac(1, s_1) - 0 = frac(1, s_1)$)