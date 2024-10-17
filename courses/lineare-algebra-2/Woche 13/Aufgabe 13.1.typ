#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Theoretische Physik: Mechanik  II\*],
  sheet-number: 13,
  problem-number: 1,
  doc
)

= Teilaufgabe i
$ v times v = Psi^(-1) (F(v,v))= Psi^(-1) det mat(x,v,v)= Psi^(-1)(0)=0 #h(5mm) forall x in V $
Die vorletzte Umformung folgt, da zwei der drei Spalten der Matrix linear abhängig sind und somit die Determinante dieser Matrix gleich Null ist. Die letzte Umformung erfolgt, da der Riesz-Isomorphismus bijektiv ist und somit der Kern von $Psi$ nur die Null enthält.

= Teilaufgabe ii
$ ip(v times w,v)=ip(v,v times w)=Psi_v (Psi^(-1)F(v,w))=Psi (Psi^(-1) f_(v,w)(v))=f_(v,w) (v)=det mat(v,v,w)=0 $
$ ip(v times w,w)=ip(w,v times w)=Psi_w (Psi^(-1) F(v,w))=Psi (Psi^(-1) f_(v,w) (w))=f_(v,w) (w)=det mat(w,v,w)=0 $

= Teilaufgabe iii
Sei $v:=vec(v_1,v_2,v_3)$ und sei $w:=vec(w_1,w_2,w_3)$. Dann gilt:
$ v times w=Psi^(-1) (f_(v,w) vec(x_1,x_2,x_3))=Psi^(-1) det mat(x_1,v_1,w_1;x_2,v_2,w_2;x_3,v_3,w_3) $
Nun wenden wir die Regel von Sarrus an und erhalten:
$ = Psi^(-1) (x_1 v_2 w_3+v_1 w_2 x_3+w_1 x_2 v_3-x_1 w_2 v_3-v_1 x_2 w_3-w_1 v_2 x_3) $
$ =Psi^(-1) (ip(vec(x_1,x_2,x_3),vec(v_2 w_3-w_2v_3,v_3 w_1-w_3 v_1,v_1w_2-w_1v_2)))=vec(v_2 w_3-w_2v_3,v_3 w_1-w_3 v_1,v_1w_2-w_1v_2) $
Somit sehen wir, dass die aus der Physik bekannten Rechenregeln für das Kreuzprodukt konform mit unserem theoretischen Überbau sind und können beruhigt diese Aufgabe abschließen. #endproof