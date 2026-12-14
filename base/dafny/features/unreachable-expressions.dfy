function Abs(n: int): nat
{
  if n < 0 then -n else n
}

method ParityLabel(n: int) returns (label: string)
  ensures label == "even" || label == "odd"
{
  match Abs(n) % 2 {
    case 0 => label := "even";
    case 1 => label := "odd";
    case _ =>
      assert false;
      expect false, "unreachable parity remainder";
      label := "odd";
  }
}

method Main() {
  var a := ParityLabel(4);
  var b := ParityLabel(7);
  print a, ", ", b, "\n";
}
