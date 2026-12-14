method RecordSign(n: int, log: seq<string>) returns (updated: seq<string>)
{
  if n > 0 {
    updated := log + ["pos"];
  } else if n == 0 {
    updated := log + ["zero"];
  } else {
    updated := log + ["neg"];
  }
}

method Main() {
  var a := RecordSign(4, []);
  var b := RecordSign(0, []);
  var c := RecordSign(-9, []);
  assert a == ["pos"] && b == ["zero"] && c == ["neg"];
  print a, ", ", b, ", ", c, "\n";
}
