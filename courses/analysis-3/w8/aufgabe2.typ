#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler], module-name: [Analysis III],
  sheet-number: [8],
  problem-number: [2],
  doc
)

= Teilaufgabe a)

Mit dem Satz von Cavalieri gilt 
$
"Vol"_2 (C) = integral_(-1)^1 dd(z) "Vol"_2 (C_z) 
$
mit 
$
C_z = {(x, y) in RR^2 | x^2 + z^2 <= 1 and y^2+z^2<=1}
$
und mit erneuter Anwendung erhalten wir 
$
= integral_(-1)^1 dd(z) integral_(-sqrt(1-z^2))^sqrt(1-z^2) dd(y) "Vol"_1 (C_(z y))
$
mit 
$
C_(z y) = {(x) in RR | x^2 + z^2 <=1 and y^2 + z^2 <= 1 }
$
und mit erneuter Anwendung erhalten wir 
$
integral_(-1)^1 dd(z) integral_(-sqrt(1-z^2))^sqrt(1-z^2) dd(y) integral_(-sqrt(1-z^2))^sqrt(1-z^2) dd(x)
$
Dieses Integral können wir berechnen. Wir erhalten
$

integral_(-1)^1 dd(z) integral_(-sqrt(1-z^2))^sqrt(1-z^2) dd(y) integral_(-sqrt(1-z^2))^sqrt(1-z^2) dd(x) &= 
integral_(-1)^1 dd(z) integral_(-sqrt(1-z^2))^sqrt(1-z^2) dd(y) 2 dot sqrt(1-z^2) \
&= 2 dot integral_(-1)^1 dd(z) sqrt(1-z^2) integral_(-sqrt(1-z^2))^sqrt(1-z^2) dd(y) \
&= 2 dot integral_(-1)^1 dd(z) sqrt(1-z^2) dot 2 dot sqrt(1-z^2) \
&= 4 dot integral_(-1)^1 dd(z) 1-z^2 \ 
&= 4 dot [z-1/3 z^3]_(-1)^1 \ 
&= 16/3 \ 
$
