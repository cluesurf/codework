let ends_sum = match {
  [] => 0,
  [only] => only,
  [first, ..rest] => first + std.array.last rest,
}
in
{
  four = ends_sum [10, 20, 30, 5],
  single = ends_sum [9],
  empty = ends_sum [],
}
