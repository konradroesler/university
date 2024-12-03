#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [7],
  problem-number: [3],
  doc
)

Einsetzen der Defintion und einfaches umformen ergibt der linken Seite ergibt
$
((T^(2, 3) circ T^(1,2))_* mu)(C) = mu((T^(2, 3) circ T^(1, 2))^(-1)(C)) \
= mu(((T^(1,2))^(-1) circ (T^(2,3))^(-1))(C)) = mu((T^(1,2))^(-1)((T^(2, 3))^(-1)(C)))
$
Umformen der rechten Seite ergibt
$
T^(2, 3)_* (T^(1,2)_* mu) (C) = T_*^(1,2) mu ((T^(2, 3))^(-1)(C)) \
= mu((T^(1,2))^(-1) ((T^2,3)^(-1) (C)))
$
Damit ist die Gleichheit gezeigt.

