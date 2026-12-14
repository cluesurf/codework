function Middle<A, B, C>(triple: (A, B, C)): B
{
  match triple
  case (_, y, _) => y
}

method Main() {
  assert Middle((1, 42, 9)) == 42;
  assert Middle(("a", "b", "c")) == "b";
  print Middle((1, 42, 9)), ", ", Middle(("a", "b", "c")), "\n";
}
