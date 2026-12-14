function add_via_closure(Integer $step, Integer $input) >> Integer {
  with($input) |$x| {
    $x + $step
  }
}

$step = 5
$result = add_via_closure($step, 7)
