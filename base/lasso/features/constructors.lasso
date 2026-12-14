<?lasso
define Rectangle => type {
  data public width::integer, public height::integer, public area::integer
  public onCreate(width::integer, height::integer) => {
    fail_if(#width <= 0 || #height <= 0, -1, 'dimensions must be positive')
    .width = #width
    .height = #height
    .area = #width * #height
  }
}

local(rect = Rectangle(3, 6))
stdoutnl(#rect->area)
?>
