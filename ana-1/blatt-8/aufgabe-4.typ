#set document(title: "Übung 8, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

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

#align(center, text(size: 22pt)[Übung 8, Aufgabe 4])
#align(center, text(size: 16pt)[Konrad Rösler])
#align(center, text(size: 16pt)[#datetime.today().display("[day]. [month repr:long] [year]")])

#v(20pt)

Kommentar: Man nimmt was man kann und wofür die Physik Vorlesung noch ausreicht.

= Aufgabe c

Eine auf einer Teilmenge von $D subset RR$ definierte Funktion $f: D arrow RR$ heißt Lipschitz-stetig mit Lipschitz-Konstante $L in RR_+$, falls   
$
|f(x) - f(x')| <= L|x-x'| text("für alle") x, x' in D
$

Jede Lipschitz-stetige Funktion $f: D arrow RR$ ist auch gleichmäßig stetig. 
