#set document(title: "Übung 6, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern", size: 12pt)

#show heading: it => {
  set text(size: 18pt)
  it  
  v(5pt)
}

#align(center, text(size: 22pt)[Übung 6, Aufgabe 4])
#align(center, text(size: 18pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

= Aufgabe a 

Ansatz:

Betrachte: 
#align(center, $display(limits(sum)_(k=1)^(infinity) frac(1,2k-1) - frac(1,2k))$)
mit dem Grenzwert $a$.
Die Umordnung, sodass der Grenzwert dieser Umordnung $frac(3,2) a$ ist, muss sich in der Form
#align(center, $display(frac(3,2) limits(sum)_(k=1)^(infinity) frac(1,2k-1) - frac(1,2k))$)
darstellen lassen. Bei Umformung erhält man 
#align(center, $display(limits(sum)_(k=1)^(infinity) frac(3,2(2k-1)) - frac(3,4k))$)
Wird die Summe so umgeformt, dass sie eine valide Umordnung der harmonischen Reihe darstellt, muss diese Reihe den Grenzwert $frac(3,2) a$ besitzen.

= Aufgabe b   
Betrachte folgende Umordnung:
#align(center, $1 - frac(1,2) + frac(1,3) - frac(1,4) + frac(1,5) - frac(1,6) - frac(1,8) + frac(1,7) - frac(1,10) - frac(1,12) - frac(1,14) - frac(1,16) + dots $)
#align(center, $+ (frac(1,2n+1) + (- frac(1,2^n+2) - frac(1,2^n+4) - ... - frac(1,2^(n+1)))) + ...$)
Diese lässt sich abschätzen zu:
#align(center, $1 - frac(1,2) + frac(1,3) - frac(1,4) + frac(1,5) - frac(1,8) - frac(1,8) + frac(1,7) - frac(1,16) - frac(1,16) - frac(1,16) - frac(1,16) + dots $)
#align(center, $+ (frac(1,2n+1) + (- frac(1,2^(n+1)) - frac(1,2^(n+1)) - ... - frac(1,2^(n+1)))) + ...$)
#align(center , $= 1 - frac(1,2) + frac(1,3) - frac(1,4) + frac(1,5) - frac(1,4) + frac(1,7) - frac(1,4) + dots $)
#align(center, $+ (frac(1,2n+1) - frac(1,4))$)
Als Reihe lässt sich dies ausdrücken als:
#align(center, $display(limits(sum)_(n=1)^(infinity) frac(1,2n+1)-frac(1,4))$)
Diese Reihe divergiert gegen $-infinity$.

#underline("Beweis"):
#align(center, $display(limits(lim)_(n arrow infinity) frac(1,2n+1) - frac(1,4) = -frac(1,4))$)
Damit ist die Folge keine Nullfolge und die Reihe divergiert. (9.2)


= Aufgabe c   

Betrachte die Reihe:
#align(center, $s := 1-1+1-1+ ...$)
Diese Reihe alterniert, also ist sie weder konvergent noch bestimmt divergent.
Für jedes Glied dieser Reihe sind also jeweils Glieder der altenrierenden harmonischen Reihe zu wählen, sodass diese -1 oder 1 als Summe ergeben. Dies ist grunsätzlich möglich, da die nicht alternierende harmonische Reihe divergiert, d.h. wir können eine beliebige Zahl, also auch 1, mit einer Partialsumme der harmonischen Reihe darstellen.

$s$ lässt sich dann darstellen als 
#align(center, $display(limits(sum)_(k = 0)^(infinity) (-1)^n limits(sum)_(n = u_k)^(u_(k+1))frac(1,n))$)
Für $s$ 
#align(center, $display(limits(sum)_(n = u_k)^(u_(k+1))frac(1,n) > 1)$)
und $u_0, u_1, ... , u_k, u_(k+1), ... in NN$ sind die richtig gewählten Schranken, sodass die obige Gleichung gilt. Werden die Schranken richtig gewählt, dann alterniert die Reihe $s$ zwischen 1 und -1.