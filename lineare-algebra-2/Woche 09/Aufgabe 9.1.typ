#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 9,
  problem-number: 1,
  doc
)

Es gilt per Aufgabenstellung, wobei wir mit $ip(dot,dot)$das Standardskalarprodukt meinen:
$ 1=||x||_2=sqrt(ip(x,x))=sqrt(x^H x) $
$ "und" 0<=||A x||_2=sqrt(ip(A x,A x))=sqrt(x^H A^H A x)=sqrt(ip(A^H A x,x)) $


Es gilt, da $A^H A$ eine hermiteische Matrix ist:
$ ip(A^H A x,x)=x^H A^H A x=x^H A^H A^H^H x=x^H (A^H A)^H x=(A^H A x)^H x=ip(x, A^H A x)  $
Somit sehen wir, dass $A^H A$ eine "selbstadjungierte Matrix" ist. Hierbei wird mit dem Begriff "selbstadjungierte Matrix" der endlichdimensionale Spezialfall eines selbstadjungierten Endomorphismuses gemeint. 

Nach Satz 3.25 existiert eine Orthonormalbasis $B:={v_1,dots,v_n}$ des $K^n$, welche aus Eigenvektoren zu den reelen Eigenwerten von $A^H A$ besteht. Wir bezeichnen den zu $v_k$ zugehörigen Eigenwert von $A^H A$ mit $lambda_k$.

Nun können wir $x$ bezüglich dieser Basis darstellen:
$x=sum_(i=1)^n mu_i v_i $

Dann gilt:
$ 1=||x||_2=sqrt(ip(x,x))=sqrt(ip(sum_(i=1)^n mu_i v_i,sum_(j=1)^n mu_j v_j))=sqrt(sum_(i=1)^n sum_(j=1)^n mu_i overline(mu_j) ip(v_i,v_j))=sqrt(sum_(i=1)^n sum_(j=1)^n mu_i overline(mu)_j delta_(i j))=sqrt(sum_(i=1)^n |mu_i|^2) $


Ferner gilt:
$ ||A x||_2=sqrt(ip(A^H A x,x)) =sqrt(ip(A^H A sum_(i=1)^n mu_i v_i,sum_(j=1)^n mu_j v_j) )=sqrt(sum_(i=1)^n sum_(j=1)^n mu_i overline(mu)_j ip(A^H A v_i,v_j)) $
$ =sqrt(sum_(i=1)^n sum_(j=1)^n mu_i overline(mu)_j ip(lambda_i v_i,v_j)  )=sqrt(sum_(i=1)^n sum_(j=1)^n mu_i overline(mu)_j lambda_i ip(v_i,v_j)) =sqrt(sum_(i=1)^n sum_(j=1)^n mu_i overline(mu)_j lambda_i delta_(i j))  =sqrt(sum_(i=1)^n |mu_i|^2 lambda_i) $
Folglich gilt, da die Wurzel der Summe der $|mu_i|^2$ gleich Eins ist und somit auch die Summe der $||mu_i|^2$ gleich Eins ist:
$ max(||A x||_2)=max(sqrt(sum_(i=1)^n |mu_i|^2 lambda_i))=max(sqrt(lambda_i))_{i in {1,dots,n}}=sqrt(lambda_max) $
#endproof


/*
Nach Lemma 3.26 existiert ein $T in "GL"_n (K)$ und $lambda_1,dots,lambda_n in RR$, sodass gilt:
$ A^H A=T^(-1) mat(lambda_1,,0;,dots.down,;0,,lambda_n) T $

Einsetzen ergibt:
$ ||A x||_2=x^H T^(-1) mat(lambda_1,,0;,dots.down,;0,,lambda_n) T x $
*/

