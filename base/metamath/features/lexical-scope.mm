$( Outer lexical scope binds base = 10 for addBase $)
$c int |- = + base addBase ( ) 5 10 15 100 $.
$v x $.
vx $f int x $.

t5 $a int 5 $.
base-outer $a |- base = 10 $.
add-base-def $a |- addBase ( x ) = ( x + 10 ) $.

${
  $( Local hypothesis inside caller scope shadows base = 100 $)
  caller.base $e |- base = 100 $.
  caller-call $p |- addBase ( 5 ) = ( 5 + 10 ) $= t5 add-base-def $.
$}
