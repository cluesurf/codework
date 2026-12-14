$( Run `metamath` and `WRITE THEOREM_LIST` to render HTML reference pages $)
$( $t
  htmldef "addTax" as "<b>addTax</b>";
$)
$c real |- = * + addTax ( , ) 1 $.
$v price rate $.
vp $f real price $.
vr $f real rate $.

$( Compute total price including tax.
   Takes base ` price ` and tax ` rate ` and defines
   ` addTax ( price , rate ) = ( price * ( 1 + rate ) ) `. $)
add-tax-def $a |- addTax ( price , rate ) = ( price * ( 1 + rate ) ) $.
