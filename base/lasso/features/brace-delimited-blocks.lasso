<?lasso
define clamp(value::integer, low::integer, high::integer)::integer => {
  if(#value < #low) => {
    return #low
  } else if(#value > #high) => {
    return #high
  } else => {
    return #value
  }
}

stdoutnl(clamp(15, 0, 10))
?>
