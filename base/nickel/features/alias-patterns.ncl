let inspect = match {
  whole @ [x, y] => { sum = x + y, original = whole },
}
in
{
  first = inspect [3, 7],
  second = inspect [0, 5],
}
