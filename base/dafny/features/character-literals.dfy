function CodePoint(ch: char): int
{
  ch as int
}

method Main() {
  var letter: char := 'A';
  var omega: char := 'Ω';
  assert CodePoint(letter) == 65;
  assert CodePoint(omega) == 937;
  print CodePoint(letter), ", ", CodePoint(omega), "\n";
}
