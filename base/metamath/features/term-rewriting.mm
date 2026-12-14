$( Peano addition rewrite axioms and checked normalization proof $)
$c nat |- = zero s add ( , ) $.
$v x y z $.
vx $f nat x $.
vy $f nat y $.
vz $f nat z $.

tzero $a nat zero $.
tsucc $a nat s ( x ) $.
tadd $a nat add ( x , y ) $.
add-zero $a |- add ( zero , y ) = y $.
add-succ $a |- add ( s ( x ) , y ) = s ( add ( x , y ) ) $.
${
  eqtr.1 $e |- x = y $.
  eqtr.2 $e |- y = z $.
  eqtr $a |- x = z $.
$}
${
  scong.1 $e |- x = y $.
  scong $a |- s ( x ) = s ( y ) $.
$}
add-1-1 $p |- add ( s ( zero ) , s ( zero ) ) = s ( s ( zero ) ) $=
  tzero tsucc tzero tsucc tadd tzero tzero tsucc tadd tsucc tzero tsucc tsucc
  tzero tzero tsucc add-succ tzero tzero tsucc tadd tzero tsucc tzero tsucc add-zero scong eqtr $.
add-2-1 $p |- add ( s ( s ( zero ) ) , s ( zero ) ) = s ( s ( s ( zero ) ) ) $=
  tzero tsucc tsucc tzero tsucc tadd tzero tsucc tzero tsucc tadd tsucc tzero tsucc tsucc tsucc
  tzero tsucc tzero tsucc add-succ tzero tsucc tzero tsucc tadd tzero tsucc tsucc add-1-1 scong eqtr $.
