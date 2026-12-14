$( Module math defines square; submodule math-test.mm can be included separately $)
$c int |- = * square ( ) 4 16 $.
$v x $.
vx $f int x $.

t4 $a int 4 $.
square-def $a |- square ( x ) = ( x * x ) $.

${
  $( Independent test section; in multi-file builds loaded via $[ math-test.mm $] $)
  test-square-4 $p |- square ( 4 ) = ( 4 * 4 ) $= t4 square-def $.
$}
