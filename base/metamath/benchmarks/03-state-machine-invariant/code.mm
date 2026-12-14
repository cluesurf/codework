$( Two-process mutual exclusion safety invariant in Metamath $)

$c phase owner state |- idle waiting critical nobody first second st one-ok two-ok safe mutex step reach ( ) $.
$v p1 p2 o s s1 s2 $.

vp1 $f phase p1 $.
vp2 $f phase p2 $.
vo $f owner o $.
vs $f state s $.
vs1 $f state s1 $.
vs2 $f state s2 $.

p-idle $a phase idle $.
p-wait $a phase waiting $.
p-crit $a phase critical $.

o-nobody $a owner nobody $.
o-first $a owner first $.
o-second $a owner second $.

t-st $a state ( st p1 p2 o ) $.

one-idle $a |- one-ok idle o $.
one-wait $a |- one-ok waiting o $.
one-crit $a |- one-ok critical first $.

two-idle $a |- two-ok idle o $.
two-wait $a |- two-ok waiting o $.
two-crit $a |- two-ok critical second $.

${
  mk-safe.1 $e |- one-ok p1 o $.
  mk-safe.2 $e |- two-ok p2 o $.
  mk-safe $a |- safe ( st p1 p2 o ) $.
$}

${
  sim.1 $e |- safe s $.
  safe-implies-mutex $a |- mutex s $.
$}

step-req1 $a |- step ( st idle p2 o ) ( st waiting p2 o ) $.
step-ent1 $a |- step ( st waiting p2 nobody ) ( st critical p2 first ) $.
step-lv1  $a |- step ( st critical p2 first ) ( st idle p2 nobody ) $.
step-req2 $a |- step ( st p1 idle o ) ( st p1 waiting o ) $.
step-ent2 $a |- step ( st p1 waiting nobody ) ( st p1 critical second ) $.
step-lv2  $a |- step ( st p1 critical second ) ( st p1 idle nobody ) $.

reach-init $a |- reach ( st idle idle nobody ) $.

${
  rstep.1 $e |- reach s1 $.
  rstep.2 $e |- step s1 s2 $.
  reach-step $a |- reach s2 $.
$}

${
  sps.1 $e |- safe s1 $.
  sps.2 $e |- step s1 s2 $.
  step-preserves-safe $a |- safe s2 $.
$}

${
  ris.1 $e |- reach s $.
  reach-implies-safe $a |- safe s $.
$}

init-safe $p |- safe ( st idle idle nobody ) $=
  p-idle p-idle o-nobody
  o-nobody one-idle
  o-nobody two-idle
  mk-safe $.

init-mutex $p |- mutex ( st idle idle nobody ) $=
  p-idle p-idle o-nobody t-st
  init-safe
  safe-implies-mutex $.

${
  rim.1 $e |- reach s $.
  reach-implies-mutex $p |- mutex s $=
    vs
    vs rim.1 reach-implies-safe
    safe-implies-mutex $.
$}
