method SumDoubled() returns (total: int)
{
  var numbers := [1, 2, 3];
  var doubled := seq(|numbers|, i requires 0 <= i < |numbers| => numbers[i] * 2);
  total := 0;
  for i := 0 to |doubled| {
    total := total + doubled[i];
  }
}

method Main() {
  var result := SumDoubled();
  print result, "\n";
}
