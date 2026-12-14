$( Floating hypotheses ($f) enforce static syntactic typecodes $)
$c int |- = * lineTotal ( , ) 3 15 45 $.
$v unitPrice quantity $.
vp $f int unitPrice $.
vq $f int quantity $.

t3 $a int 3 $.
t15 $a int 15 $.
t45 $a int 45 $.
tmul $a int ( unitPrice * quantity ) $.
tline $a int lineTotal ( unitPrice , quantity ) $.

line-total-def $a |- lineTotal ( unitPrice , quantity ) = ( unitPrice * quantity ) $.
line-total-15-3 $p |- lineTotal ( 15 , 3 ) = ( 15 * 3 ) $= t15 t3 line-total-def $.
