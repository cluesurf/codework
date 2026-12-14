type Percentage = Integer[0, 100]

function scale_score(Percentage $p) >> Integer {
  $p * 10
}

$valid = scale_score(85)
# scale_score(120) is rejected by the Percentage range constraint
