let compare_pair = match {
  [x, y] if x == y => "equal",
  [x, y] if x > y => "greater",
  [x, y] => "less",
}
in
{
  equal = compare_pair [3, 3],
  greater = compare_pair [5, 2],
  less = compare_pair [1, 4],
}
