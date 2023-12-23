#set document(title: "Übung 8, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern", size: 12pt)
#show heading: it => {
  if it.level == 1 {
    set text(size: 18pt)
    it
    v(6pt)
  } else if it.level == 2 {
    set text(size: 16pt)
    it
    v(4pt)
  } else if it.level >= 3 {
    set text(size: 14pt)
    it 
    v(2pt)
  }
}

#align(center, text(size: 22pt)[Übung 8, Aufgabe 3])
#align(center, text(size: 16pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

#v(20pt)

= Aufgabe a 

$
2^(3^x) &= 3^(4^x) \
exp(log 2 dot 3^x) &= exp(log 3 dot 4^x) \
exp(log 2 dot exp(x dot log 3)) &= exp(log 3 dot exp(log 4 dot x)) \
log 2 dot exp(x dot log 3) &= log 3 dot exp(log 4 dot x) \
(log 2)/(log 3) &= (exp(log 4 dot x))/exp(log 3 dot x) \
(log 2)/(log 3) &= exp(log 4 dot x - log 3 dot x ) \
log((log 2)/(log 3)) &= x(log 4 - log 3) \
x &= log((log 2)/(log 3))/(log 4 - log 3) \
x &= log((log 2)/(log 3))/((log 4)/(log 3))
$

= Aufgabe b   

#underline("Zwischenbeweis"): $log_5(x^k) = k log_5(x)$

$
x^k = exp_5(k dot log_5 x) ==>
$
$
log_5(x^k) = log_5(exp_5(k dot log_5 x)) = k dot log_5(x) 
$


#underline("Beweis der p-q-Formel"):

$
x^2 + p x + q = 0 
$

$
(x + p/2)^2 - p^2/4 + q = 0 \
(x + p/2)^2 = p^2/4 -q \
x + p/2 = sqrt(p^2/4 - q) \
x = -p/2 plus.minus sqrt(p^2/4 - q) \
checkmark
$

#underline("Lösung"):
$
2(log_5 x)^2 + log_5(x^3) &= 2 \
2(log_5 x)^2 + 3 log_5 x &= 2 \
$
$
text("Substitution") \
$
$
2z^2 + 3z - 2 &= 0 \
z^2 + 3/2 z - 1 &= 0 \
$
$
text("p-q-Formel") \
$
$
z_(1,2) = -3/4 plus.minus sqrt(9/16 + 1) \
z_1 = 1/2, z_2 = -2
$ 
