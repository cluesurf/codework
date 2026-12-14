<?lasso
define applyTwice(fn, value::integer)::integer => {
  return #fn(#fn(#value))
}

stdoutnl(applyTwice({ return #1 + 3 }, 4))
?>
