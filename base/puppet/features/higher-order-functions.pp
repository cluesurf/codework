function apply_twice(Integer $value, Integer $delta) >> Integer {
  [1, 2].reduce($value) |$acc, $_| {
    $acc + $delta
  }
}

$result = apply_twice(4, 3)
