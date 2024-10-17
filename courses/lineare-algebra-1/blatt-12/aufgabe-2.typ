#import "../utils.typ": page_header

#set document(title: "Übung 12, Aufgabe 2", author: "Conrad Chisolm und Konrad Rösler")

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 12, Aufgabe 2", "Conrad Chisolm und Konrad Rösler")

= Teilaufgabe i

Beide Basisvektoren aus $E_2$ werden mit der Abbildung $f$ abgebildet.
$
f(e_1) = vec(1,1,0) = 1 dot e_1 + 1 dot e_2 + 0 dot e_3 
$
$
f(e_2) = vec(1,0,1) = 1 dot e_1 + 0 dot e_2 + 1 dot e_3
$
Damit ergeben sich die Koeffizienten der Darstellungsmatrix $A_f^(E_2, E_3)$
$
A_f^(E_2, E_3) = mat(1,1;1,0;0,1)
$

= Teilaufgabe ii

Um die Darstellungsmatrix $A_(Phi_(B_2))^(E_2, E_2)$ zu bilden werden die Basisvektoren aus $E_2$ mit der Abbildung $Phi_(B_2)$ abgebildet. Diese Abbildung ist definiert durch
$
Phi_(B_2): RR^2 -> RR^2, space (a_1, a_2) arrow.bar sum a_i b_i wide b_i in B_2
$
Es ergibt sich
$
Phi_(B_2) (e_1) = Phi_(B_2) (vec(1,0)) = vec(1,2) = 1 dot e_1 + 2 dot e_2
$
und 
$
Phi_(B_2) (e_2) = Phi_(B_2) (vec(0,1)) = vec(1,3) = 1 dot e_1 + 3 dot e_2
$
Damit ergeben sich die Koeffizienten der Darstellungsmatrix 
$
A_(Phi_(B_2))^(E_2, E_2) = mat(1,1;2,3)
$
Die inverse Matrix lässt sich mit dem Wissen aus dem letzten Aufgabenblatt ermitteln.
$
(A_(Phi_(B_2))^(E_2, E_2))^(-1) = mat(3,-2;-1,1)
$

Für die Darstellungsmatrix $A_(Phi_(B_3))^(E_3, E_3)$ ergibt sich das gleiche Verfahren. Die Abbildung $Phi_(B_3)$ ist definiert durch
$
Phi_(B_3): RR^3 -> RR^3, space (a_1, a_2, a_3) arrow.bar sum a_i b_i wide b_i in B_3
$
Es ergibt sich 
$
Phi_(B_3) (e_1) = Phi_(B_3) (vec(1,0,0)) = vec(3,2,3) = 3 dot e_1 + 2 dot e_2 + 3 dot e_3
$
und 
$
Phi_(B_3) (e_2) = Phi_(B_1) (vec(0,1,0)) = vec(-4,-4,-5) = (-4) dot e_1 + (-4) dot e_2 + (-5) dot e_3
$
und
$
Phi_(B_3) (e_3) = Phi_(B_1) (vec(0,0,1)) = vec(1,1,1) = 1 dot e_1 + 1 dot e_2 + 1 dot e_3
$
so ergeben sich wieder die Koeffizienten der Matrix
$
A_(Phi_(B_3))^(E_3, E_3) = mat(3,-4,1;2,-4,1;3,-5,1)
$
und für die inverse Matrix gilt
$
(A_(Phi_(B_3))^(E_3, E_3))^(-1) = mat(1,-1,0;1,0,-1;2,3,-4)
$
Es soll gelten
$
A_(Phi_(B_3))^(E_3, E_3) dot (A_(Phi_(B_3))^(E_3, E_3))^(-1) = I_3
$
Probe:
$
mat(3,-4,1;2,-4,1;3,-5,1) dot mat(1,-1,0;1,0,-1;2,3,-4) \
= mat(1 dot 3 + 1 dot (-4) + 2 dot 1, (-1) dot 3 + 0 dot (-4) + 3 dot 1, 0 dot 3 + (-1) dot (-4) + (-4) dot 1; 1 dot 2 + 1 dot (-4) + 2 dot 1, (-1) dot 2 + 0 dot (-4) + 3 dot 1, 0 dot 2 + (-1) dot (-4) + (-4) dot 1; 1 dot 3 + 1 dot (-5) + 2 dot 1, (-1) dot 3 + 0 dot (-5) + 3 dot 1, 0 dot 3 + (-1) dot (-5) + (-4) dot 1) \
= mat(1,0,0;0,1,0;0,0,1) = I_3
$

= Teilaufgabe iii

Mit Lemma 5.29 bilden wir die Darstellungsmatrix aus den Matrizen der vorigen Teilaufgaben. Es gilt 
$
A_f^(B_2, B_3) &= (Phi_(B_3))^(-1) dot A_f^(E_2, E_3) dot Phi_(B_2) \
&= mat(1, -1, 0; 1, 0, -1; 2, 3, -4) dot mat(1,1;1,0;0,1) dot mat(1,1;2,3) \
&= mat(1,-1,0;1,0,-1;2,3,-4) dot mat(3,4;1,1;2,3) \
&= mat(2,3;1,1;1,-1)
$
Die Matrizen werden dabei von rechts nach links multipliziert.
