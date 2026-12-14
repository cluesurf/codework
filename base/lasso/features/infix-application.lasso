<?lasso
define integer->divides(b::integer)::boolean => {
  return #b % self == 0
}

stdoutnl(3->divides(12))
?>
