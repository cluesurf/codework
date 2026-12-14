let middle = match {
  [_, center, _] => center,
}
in
{
  number_middle = middle [1, 42, 9],
  string_middle = middle ["a", "b", "c"],
}
