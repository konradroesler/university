#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 8,
  problem-number: 3,
  doc
)

#set math.equation(numbering: "(1)") //Ja, ich brauche heute mal Namen für meine Gleichungen :/

= Teilaufgabe i)
Sei $A:=mat(a,b;c,d)$. Aufgrund der Orthogonalität gilt $A dot A^T =I_n$, d.h.:

$ mat(a,b;c,d) dot mat(a,c;b,d)=mat(a^2+b^2, a c+b d; a c+b d, c^2+d^2)=mat(1,0;0,1) $

Hieraus folgt, dass gilt:
$ a^2+b^2=c^2+d^2=1 $
Da die Matrix reelwertig ist und $a^2,b^2,c^2,d^2 in RR^+$ gilt, folgt, dass $a,b,c,d in [-1,1]$ gelten muss. 

Auch folgt aus (1), dass gelten muss:
$ a c +b d=0 $

Aufgrund der Bedingung, dass die Determinante von $A$ gleich $1$ sein soll, gilt:
$ det(A)=a d-b c=1 $

Falls $a=0$ gilt, so folgt mit (2), dass $b= plus.minus 1$ gilt. Mit $(3)$ folgt dann, dass $d=0$ gilt und mit (4) folgt, dass $c=minus.plus 1$ gilt. In diesem Fall wäre die Matrix in der von der Aufgabenstellung geforderten Form. Daher nehmen wir nun o.B.d.A. an, dass $a eq.not 0$ gelte.

//Gilt $d=0$, so folgt mit (2), dass $c=plus.minus 1$ gilt und mit (3), dass $a=0$ gelten würde. Also gilt $a=0 <==> d=0$. Daher können wir o.B.d.A. auch annehmen, dass $d eq.not 0$ gilt.

Dann können wir (3) wie folgt umschreiben:
$ c=-(b d)/a $

Einsetzen in (4) ergibt:
$ a d+(b^2 d)/a=1 ==> a^2 d +b^2 d=a ==> d(a^2+b^2)=a overbrace(==>,(2)) d=a $

Mit (3) folgt nun, dass gilt:
$ a c=-b d overbrace(==>,(6)) a c=-b a overbrace(==>,a eq.not 0) c=-b $

Somit folgt aus (6) und (7), dass jede Matrix in $S O_2$ die folgende Form mit $a,b in [-1,1]$ hat:
$ A= mat(a,b;-b,a) $ #endproof


= Teilaufgabe ii)
Nun gilt $det(A) eq.not 1$, d.h. wir können nicht mehr mit (4) aus dem ersten Aufgabenteil arbeiten. Jedoch behalten Gleichungen (1), (2) und (3) weiter ihre Gültigkeit. 

Ferner gilt weiterhin, dass die Matrix reelwertig ist und $a^2,b^2,c^2,d^2 in RR^+$ richtig ist, sodass folgt, dass $a,b,c,d in [-1,1]$ gelten muss.  

Falls $b=0$ gilt, so folgt mit (2), dass $a= plus.minus 1$ gilt. Mit $(3)$ folgt dann, dass $c=0$ gilt. Mit (3) folgt, dass $d=minus.plus 1$ gilt. Insbesondere hat $d$ das umgekehrte Vorzeichen von $a$, da $A$ sonst Determinante $1$ hätte und somit nicht in $O_2 without S O_2$ liegen würde. In diesem Fall wäre die Matrix in der von der Aufgabenstellung geforderten Form. Daher nehmen wir nun o.B.d.A. an, dass $b eq.not 0$ gelte.

Dann können wir (3) wie folgt umschreiben:
$ d=-(a c)/b $


Einsetzen von (9) in (2) ergibt:
$ c^2+(a^2 c^2)/b^2=1 ==> b^2 c^2+a^2 c^2=b^2==> c^2(b^2+a^2)=b^2 overbrace(==>, (2) ) c^2=b^2 $

Einsetzen von (10) in (2) ergibt:
$ a^2+c^2=d^2+c^2 ==> a^2=d^2 $

Aus (10) und (11) folgt, dass gilt:
$ a=plus.minus d #h(5mm) , #h(5mm) b=plus.minus c $

Wenn $c=-b$ gilt, so folgt mit (9), dass gelten muss $a=d$. In diesem Fall gilt jedoch:
$ det(A)=a d-b c=a^2+b^2=1 $
Da jedoch die Determinante von $A$ ungleich $1$ sein soll, kann dieser Fall nicht eintreten. Daher gilt $c=b$ und mit (9) folgt daraus, dass gelten muss $a=-d$. Hierfür gilt:
$ det(A)=a d-b c=-a^2-b^2=-(a^2+b^2)=-1 $
Dies ist der einzige zulässige Fall, sodass folgt, dass alle Matrizen in $O_2 without S O_2$ die folgende Form mit $a,b in [-1,1]$ haben:
$ A=mat(a,b;b,-a) $#endproof