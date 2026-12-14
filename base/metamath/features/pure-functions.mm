$( Metamath expressions are purely mathematical with zero I/O or mutation $)
$c int |- = + * squareSum ( , ) $.
$v a b $.
va $f int a $.
vb $f int b $.

square-sum-def $a |- squareSum ( a , b ) = ( ( a * a ) + ( b * b ) ) $.

$( Pure referential transparency: equal inputs always yield equal outputs $)
${
  eq.1 $e |- a = b $.
  square-sum-congr $a |- squareSum ( a , a ) = squareSum ( b , b ) $.
$}
