#set document(title: "Übung 4, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it
  v(8pt)
}

#align(center, text(size: 22pt, "Übung 4, Aufgabe 4"))
#align(center, text(size: 17pt, "Konrad Rösler"))
#align(center, text(size: 17pt, datetime.today().display("[day]. [month repr:long] [year]")))

= Aufgabe a 
Die Zahlen sind nie größer oder gleich 2, weswegen wir für die Darstellung als Reihe die untere Grenze mit 0 wählen können, da negative $k$ für die Darstellung der Vorkommastellen zuständig sind und wir nicht mehr als eine benötigen. \ 
$x_0 = 1, 1_2$ \
Beweis:
#align(center, $x_0 = sum_(k=0)^0 z_k (frac(1,2))^k = 1 dot (frac(1,2))^0 = 1, z_k in {0, 1}, z_0 = 1$)
$x_1 = frac(3,2), 1.1_2 $ \
Beweis: \
#align(center, $x_1 = sum_(k = 0)^1 z_k (frac(1,2))^k = 1 dot frac(1,2)^0 + 1 dot frac(1,2)^1 = 1+ frac(1,2) = frac(3,2) $)
$x_2 = frac(17,12), 1.01 overline(10)_2$ \
Beweis:\
#align(center, $x_2 = sum_(k=0)^(infinity) z_k (frac(1,2))^k = 1 dot 1 + 0 dot frac(1,2) + 1 dot frac(1,4) + sum_(k = 3)^(infinity) z_k (frac(1,2))^k$)
#align(center, $= frac(5,4) + sum_(k=3)^(infinity) (frac(1,2))^(2k) + 0 dot (frac(1,2))^(2k+1) = frac(5,4) + sum_(k=3)^(infinity) (frac(1,4))^(k)$)
Zwischenrechnung: \
#align(center, $sum_(k = 0)^(infinity) z_k (frac(1,4))^(k) = frac(1 - frac(1,4)^(k+1), 1-frac(1,4))$)
#align(center, $sum_(k = 0)^(infinity) z_k (frac(1,4))^(k) = frac(1, frac(3,4)) = frac(4,3)$)
#align(center, $sum_(k = 3)^(infinity) = frac(4,3) - 1 - frac(1,4) = frac(1, 12)$)

#align(center, $x_2 = frac(5,4) + frac(1,12) = frac(4,3) = frac(16,12)$) 

$x_3 = frac(577, 408), 1.011 overline(0101000)_2$ \


= Aufgabe b 
$sqrt(2) = 1.01101010000010011110_2$ \