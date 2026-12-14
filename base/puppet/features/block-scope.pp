$total = 10

$inner_total = with(25) |$total| {
  $total
}

$pair = [$inner_total, $total]
notice($pair)
