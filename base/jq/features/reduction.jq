def sumWithReduce:
  reduce .[] as $x (0; . + $x);

[[1, 2, 3], [4, 5, 6]] as $matrix
| {
    rowSums: ($matrix | map(sumWithReduce)),
    total: ($matrix | map(sumWithReduce) | sumWithReduce)
  }
