#import "../utils.typ": bold, italic, page_header

#set document(title: "Übung 10, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 10, Aufgabe 4", "Konrad Rösler")

$
HH := {z in CC | "Im"(z) > 0}
$
Gegeben ist die Abbildung 
$
T: HH -> HH, space T(z) := -1/z
$

#bold[Abgeschlossenheit:] Wähle ein $z in HH$. Es ist zu zeigen: $T(z) in CC$
$
z in HH ==> "Im"(z) > 0
$
Es gilt 
$
T(z) = T(a + b i) = -1/(a + b i) = -(a-b i)/(a^2+b^2) = (-a + b i)/(a^2 + b^2) \
==> space b/(a^2 + b^2) > 0 space checkmark
$

#bold[Injektivität:] Wähle $z_1, z_2 in CC$. Es gilt 
$
T(z_1) = T(z_2) ==> -1/z_1 = -1/z_2 ==> -z_2 = -z_1 \
==> z_1 = z_2 ==> T "injektiv"
$

#bold[Surjektivität:] Wähle ein $z in CC$ mit $T(w) = z$

