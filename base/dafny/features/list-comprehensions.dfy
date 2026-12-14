function EvenSquares(): seq<int>
{
  seq(5, i => ((i + 1) * 2) * ((i + 1) * 2))
}

method Main() {
  var result := EvenSquares();
  assert result == [4, 16, 36, 64, 100];
  print result, "\n";
}
