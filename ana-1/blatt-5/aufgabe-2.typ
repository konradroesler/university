#set document(title: "Blatt 5, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(font: "New Computer Modern")
#show heading: it => {
  set text(size: 16pt)
  it 
  v(8pt)
}

#align(center, text("Übung 5, Aufgabe 2", size: 22pt))
#align(center, text("Konrad Rösler", size: 17pt))
#align(center, text(datetime.today().display("[day]. [month repr:long] [year]"), size: 17pt))

#align(center, $h = g op(circle.small) h, #h(20pt) f: X arrow Z, #h(20pt) g: Y arrow Z$)

= Aufgabe a 

Zu zeigen:
#align(center, $h text("injektiv") ==> f text("injektiv") \ h text("injektiv") <==> forall x_1, x_2 in X: h(x_1) = h(x_2) ==> x_1 = x_2 \ f text("injektiv") <==> forall x_1, x_2 in X: f(x_1) = f(x_2) ==> x_1 = x_2$)

Beweis durch Kontraposition: \
Angenommen, $f$ ist nicht injektiv, dann existiert ein paar $x_1, x_2 in X, x_1 != x_2$, für die $f(x_1) = f(x_2)$ gilt. Wenn dies gilt, dann gilt auch $g(f(x_1)) = g(f(x_2))$. Dann ist auch $h$ nicht injektiv, denn es gilt $g(f(x_1)) = g(f(x_2))$ aber $x_1 != x_2$. 

= Aufgabe b
Zu Zeigen:
#align(center, $h text("surjektiv") ==> g text("surjektiv") \ h text("surjektiv") <==> f(X) = Z \ g text("surjektiv") <==> g(Y) = Z$)
Beweis durch Kontraposition: \
Angenommen, $g$ ist nicht surjektiv, dann existiert ein $z in Z$, für das kein $y in Y$ existiert, sodass $g(y) = z$ gilt. Da $y = f(x)$ gilt, folgt, dass es dann auch kein $x in X$ gibt, sodass $g(f(x)) = g(y) = z$ gilt. Dann ist auch $h$ nicht surjektiv.

= Aufgabe c   
Zu zeigen:
#align(center, $h text("surjektiv") ==> f text("surjektiv") \ h text("surjektiv") <==> f(X) = Z \ f text("surjektiv") <==> f(X) = Y$)

Gegenbeispiel:\
#align(center, $X = {1}, #h(3pt) Y = {2, 3}, Z = {4}, #h(10pt) f: X arrow Y, x arrow.bar 2 #h(10pt) g: Y arrow Z, y arrow.bar 4$)
In diesem Beispiel ist $h$ surjektiv, denn $4$ wird als einziges Element der Zielmenge von $g(f(1)) = 4$ getroffen. Jedoch ist $f$ nicht surjektiv, denn die Urbildmenge $f^(-1)({3})$ ist leer. Es folgt, dass die Aussage falsch ist, denn $(w ==> f) <==> f$.

Zu zeigen:\
#align(center, $h text("surjektiv") ==> g text("injektiv") \ h text("surjektiv") <==> f(X) = Z \ g text("injektiv") <==> forall y_1, y_2 in Y: g(y_1) = g(y_2) ==> y_1 = y_2$)

Gegenbeispiel: \
#align(center, $X = {1}, #h(3pt) Y = {2, 3}, Z = {4}, #h(10pt) f: X arrow Y, x arrow.bar 2 #h(10pt) g: Y arrow Z, y arrow.bar 4$)

In diesem Beispiel ist $h$ surjektiv, denn $4$ wird als einziges Element der Zielmenge von $g(f(1)) = 4$ getroffen. Jedoch ist $g$ nicht injektiv, denn es gilt $f(2) = f(3)$, aber auch $2 != 3$. Die zu zeigende Aussage ist folglich falsch.

= Aufgabe d 
Nach Definition Z3.12 exstiert zu der bijektiven Abbildung $g op(circle.small) f$ eine Umkerhabbildung $(g op(circle.small) f)^(-1)$. Für diese Abbildung gilt
#align(center, $(g op(circle.small) f)^(-1) = f^(-1) op(circle.small) g^(-1)$)
#text(weight: 600, size:13pt)[Beweis:] \
Es muss nach Definition Z3.12 gelten
#align(center, $(g op(circle.small) f) op(circle.small) (g op(circle.small) f)^(-1) = text("Id")_Z$)
Wir prüfen die obige Aussage, indem wir in diese Definition einsetzen.
#align(center, $(g op(circle.small) f) op(circle.small) f^(-1) op(circle.small) g^(-1) $)
Nach Bem 1 aus dem Skript zu Abbildungen ist die Komposition von Verknüpfungen immer assoziativ. Es folgt
#align(center, $= g op(circle.small) (f op(circle.small) f^(-1)) op(circle.small) g^(-1) $)
Aus Definition Z3.12 folgt
#align(center, $= g op(circle.small) text("Id")_Z op(circle.small) g^(-1) $)
Aus der Definition der Identität $text("Id")_X$ folgt
#align(center, $= g op(circle.small) g^(-1) $)
Nach Definition Z3.12 folgt 
#align(center, $= text("Id")_Z #h(5pt) checkmark$)

#heading("Surjektivität von f")
Angenommen, $f$ ist nicht surjektiv. Mit der Vorbretrachtung haben wir gezeigt, dass eine eindeutige Umkehrabbildung $f^(-1)$ zu $f$ existieren muss. Da $f$ als nicht surjektiv angenommen wird, existiert jedoch ein Element $b in B$, für das kein $a in A$ mit $f(a) = b$ existiert, das bedeutet, die Urbildmenge von $b$, also $f^(-1)({b})$ ist leer. Die Umkehrabbildung ist somit für $f^(-1)(b)$ ist somit nicht wohldefiniert. Es existiert also keine Umkehrabbildung zu $f$. Dies ist ein Widerspruch zu der Vorraussetzung, dass $g op(circle.small) f$ bijektiv ist. Daraus folgt, dass $f$ surjektiv sein muss.

#heading("Injektivität von h")
Angenommen, $h$ ist nicht injektiv. Mit der Vorbetrachtung haben wir gezeigt, dass eine eindeutige Umkehrabbildung $h^(-1)$ zu $h$ existieren muss. Da $h$ als nicht injektiv angenommen wird, existiert jedoch ein Element $b in B$, für das zwei Elemente $a in A$ mit $f(a) = b$ exsitieren. Das bedeutet, das die Urbildmenge von $b$, also $f^(-1)({b})$ zwei Elemente enthält. Die Umkehrabbildung ist somit für $f^(-1)(b)$ nicht eindeutig und somit nicht wohldefiniert. Es existiert also keine Umkehrabbildung zu $h$. Dies ist ein Widerspruch zu der Vorraussetzung, dass $h op(circle.small) g$ bijektiv isst. Daraus folgt, dass $h$ injektiv sein muss.