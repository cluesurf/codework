$( Unary natural number addition and commutativity steps in Metamath $)

$c term |- = + 0 S ( ) $.
$v a b c $.

ta $f term a $.
tb $f term b $.
tc $f term c $.

tz $a term 0 $.
ts $a term S a $.
tadd $a term ( a + b ) $.

eq-refl $a |- a = a $.

${
  eq-sym.1 $e |- a = b $.
  eq-sym $a |- b = a $.
$}

${
  eq-trans.1 $e |- a = b $.
  eq-trans.2 $e |- b = c $.
  eq-trans $a |- a = c $.
$}

${
  eq-succ.1 $e |- a = b $.
  eq-succ $a |- S a = S b $.
$}

ax-add-zero-left $a |- ( 0 + a ) = a $.
ax-add-succ-left $a |- ( S a + b ) = S ( a + b ) $.

add-zero-right-0 $p |- ( 0 + 0 ) = 0 $=
  tz ax-add-zero-left $.

${
  azrs.1 $e |- ( a + 0 ) = a $.
  add-zero-right-step $p |- ( S a + 0 ) = S a $=
    ta ts tz tadd
    ta tz tadd ts
    ta ts
    ta tz ax-add-succ-left
    ta tz tadd ta azrs.1 eq-succ
    eq-trans $.
$}

add-succ-right-0 $p |- ( 0 + S b ) = S ( 0 + b ) $=
  tz tb ts tadd
  tb ts
  tz tb tadd ts
  tb ts ax-add-zero-left
  tz tb tadd ts tb ts
  tz tb tadd tb tb ax-add-zero-left eq-succ
  eq-sym
  eq-trans $.

${
  asrs.1 $e |- ( a + S b ) = S ( a + b ) $.
  add-succ-right-step $p |- ( S a + S b ) = S ( S a + b ) $=
    ta ts tb ts tadd
    ta tb tadd ts ts
    ta ts tb tadd ts
    ta ts tb ts tadd
    ta tb ts tadd ts
    ta tb tadd ts ts
    ta tb ts ax-add-succ-left
    ta tb ts tadd ta tb tadd ts asrs.1 eq-succ
    eq-trans
    ta ts tb tadd ts
    ta tb tadd ts ts
    ta ts tb tadd ta tb tadd ts ta tb ax-add-succ-left eq-succ
    eq-sym
    eq-trans $.
$}

${
  ac0.1 $e |- ( b + 0 ) = b $.
  add-comm-0 $p |- ( 0 + b ) = ( b + 0 ) $=
    tz tb tadd
    tb
    tb tz tadd
    tb ax-add-zero-left
    tb tz tadd tb ac0.1 eq-sym
    eq-trans $.
$}

${
  acs.1 $e |- ( a + b ) = ( b + a ) $.
  acs.2 $e |- ( b + S a ) = S ( b + a ) $.
  add-comm-step $p |- ( S a + b ) = ( b + S a ) $=
    ta ts tb tadd
    tb ta tadd ts
    tb ta ts tadd
    ta ts tb tadd
    ta tb tadd ts
    tb ta tadd ts
    ta tb ax-add-succ-left
    ta tb tadd tb ta tadd acs.1 eq-succ
    eq-trans
    tb ta ts tadd
    tb ta tadd ts
    acs.2
    eq-sym
    eq-trans $.
$}
