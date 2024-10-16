#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 4,
  problem-number: 4,
  doc
)

#let ct = $cal(T)$

= Teilaufgabe a

$
ct_1 = {emptyset, X},\ ct_2 = cal(P)(X),\ ct_3 = {emptyset, {a}, {b}, {a, b}, X},\ ct_4 = {emptyset, {b}, {c}, {b, c}, X}, \
ct_5 = {emptyset, {a}, {c}, {a, c}, X},\
ct_6 = {emptyset, {a}, X}, \
ct_7 = {emptyset, {b} X},\
ct_8 = {emptyset, {c}, X},\
ct_9 = {emptyset, {a, c}, X},\
ct_10 = {emptyset, {a, b}, X},\
ct_11 = {emptyset, {b, c}, X},\
ct_12 = {emptyset, {a}, {a, c}, X},\
ct_13 = {emptyset, {b}, {a, c}, X},\
ct_14 = {emptyset, {c}, {a, c}, X},\
ct_15 = {emptyset, {a}, {a, b}, X},\
ct_16 = {emptyset, {b}, {a, b}, X},\
ct_17 = {emptyset, {c}, {a, b}, X},\
ct_18 = {emptyset, {a}, {b, c}, X},\
ct_19 = {emptyset, {b}, {b, c}, X},\
ct_20 = {emptyset, {c}, {b, c}, X},\
$

= Teilaufgabe b

Es gilt $ct_3 isomorph ct_4 isomorph ct_5$, $ct_6 isomorph ct_7 isomorph ct_8$,$ct_9 isomorph ct_10 isomorph ct_11$.

= Teilaufgabe c

Eine obere Schranke ist mit Sicherheit $abs(cal(P)(cal(P)(X)))$. Jede Topologie ist der Teilmenge der Potenzmenge von $X$, also können maximal alle Teilmengen von der Potenzmenge von $X$ eine Topologie bilden.

