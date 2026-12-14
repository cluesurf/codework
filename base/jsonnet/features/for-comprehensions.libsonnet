local evenSumPairs(xs, ys) = [
  [x, y]
  for x in xs
  for y in ys
  if (x + y) % 2 == 0
];

{
  pairs: evenSumPairs([1, 2, 3], [10, 20]),   // [[2, 10], [2, 20]]
}
