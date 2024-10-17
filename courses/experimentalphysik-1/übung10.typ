#import "utils.typ": bold, page_header, sect_delim

#set document(title: "Physik 1, Übung 11", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Physik 1, Übung 11", "Konrad Rösler")

= Aufgabe 1

=== 1.1
$
r = A_1/A_2
$
$
A_1 = r_1^2 pi " und " A_2 = r_2^2 pi
$
$
r = (r_1/r_2)^2
$
$
I_M_1 = rho_1 A_1 v " und " I_M_2 = rho_2 A_2 v 
$
$
I_M_1 = I_M_2 \
rho_1 A_1 v = rho_2 A_2 v \
rho_1/rho_2 = A_2 / A_1
$
$
"rRho" = r^(-1) 
$
=== 1.2
$
I_V_1 = A_1 v " und " I_V_2 = A_2 v 
$
$
I_V_1 / I_V_2 = A_1 / A_2
$
$
"rI" = r
$
=== 1.3
$
h_1 = 11"cm" 
$
$
==> I_V_1 = A_1 v_1 = A_1 sqrt(2 g h_1)
$
$
I_V_2 = A_2 v_2 = A_2 sqrt(2 g h_2)
$
$
I_V_1 = I_V_2 \
A_1 sqrt(2 g h_1) = A_2 sqrt(2 g h_2) \
(A_1/A_2)^2 2 g h_1 = 2 g h_2 \ 
(A_1/A_2)^2 h_1 = h_2 \
$
$
h_2 = h_1 (A_1/A_2)^2
$

= Aufgabe 2

Nach der Bernoulli-Gleichung gilt:
$
P_0 + rho g h_1 + 1/2 rho v_1^2 = P_0 + rho g h_2 + 1/2 rho v_2^2 \
rho g h_1 + 1/2 rho v_1^2 = rho g h_2 + 1/2 rho v_2^2 \
$
Der Unterschied des Athmosphärendrucks ist bei $Delta h = 210"m"$ vernachlässigbar. Mit $h_2 = 0$ gilt 
$
rho g h_1 + 1/2 rho v_1^2 = 1/2 rho v_2^2
$
$
==> 2 g h_1 + v_1^2 = v_2^2 ==> v_2 = sqrt(2 g h_1 + v_1^2) 
$
#sect_delim
$
P_2 = A_2 v_2 " aber auch " P_2 = P_1 + rho g h_1 \
==> A_2 v_2 = A_1 v_1 + rho g h_1 \
==> A_2 = (A_1 v_1 + rho g h_1) / v_2
$  
#sect_delim
$
P_1 = A_1 v_1 " und " P_2 = A_2 v_2 
$
$
Delta P = P_2 - P_1 = A_2 v_2 - A_1 v_1
$

