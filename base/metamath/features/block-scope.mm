$( Nested ${ ... $} confines inner hypotheses to the block $)
$c int pair |- = total innerTotal ( , ) 10 25 $.

outer-total $a |- total = 10 $.

${
  $( Inner block hypothesis applies only until $} $)
  inner.total $e |- total = 25 $.
  inner-save $a |- innerTotal = 25 $.
$}

$( After $} closes, outer-total remains 10 alongside innerTotal = 25 $)
result-pair $a |- pair ( innerTotal , total ) = ( 25 , 10 ) $.
