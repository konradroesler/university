#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [4],
  problem-number: [2],
  doc
)

$
mu^* (X) = mu^* (A sect X) + mu^* (X without A)
$
Aus der Subadditiviät von $mu^*$ folgt
$
mu^* (X) = mu^* ((A sect X) union (X without A)) <= mu^* (A sect X) + mu^* (X without A)
$

Weiterhin ist
$
mu^* (X) = inf{tilde(mu) (A) | A in R^arrow.t, A supset X}
$
Damit gilt
$
mu^* (A sect X) + mu^* (X without A) &= inf{tilde(mu) (A sect X) | A in R^arrow.t, A supset X} + inf{tilde(mu) (X without A) | A in R^arrow.t, A supset X} \
&<= inf{tilde(mu) (A sect X) + tilde(mu) (X without A) | A in R^arrow.t, A supset X} \
&= inf{tilde(mu) (X) | A in R^arrow.t, A supset X} \
&= mu^* (X)
$

Damit ist links $<=$ rechts und links $>=$ rechts gezeigt. Es folgt links $=$ rechts. Also ist jedes $A in cal(A)$ Caratheodory-messbar bezüglich $mu^*$.
