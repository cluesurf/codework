$( Transport v : Vec(n, Int) to Vec(m, Int) across proof witness n = m $)
$c nat type term |- = : Vec Int ( , ) $.
$v n m v $.
vn $f nat n $.
vm $f nat m $.
vv $f term v $.

${
  eq.h $e |- n = m $.
  vec.h $e |- v : Vec ( n , Int ) $.
  vec-transport $a |- v : Vec ( m , Int ) $.
  vec-transport-thm $p |- v : Vec ( m , Int ) $= vn vm vv eq.h vec.h vec-transport $.
$}
