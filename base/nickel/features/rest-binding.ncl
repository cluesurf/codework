let split = fun [head, ..tail] =>
  {
    head = head,
    tail = tail,
  }
in
{
  four = split [10, 20, 30, 40],
  single = split [7],
}
