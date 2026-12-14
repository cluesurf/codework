function FirstOrDefault<T>(items: seq<T>, fallback: T): T
{
  if |items| > 0 then items[0] else fallback
}

method Main() {
  var firstNum := FirstOrDefault([10, 20], 0);
  var firstWord := FirstOrDefault([], "none");
  assert firstNum == 10 && firstWord == "none";
  print firstNum, ", ", firstWord, "\n";
}
