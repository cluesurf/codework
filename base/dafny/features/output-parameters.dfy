method TryParsePort(text: string) returns (ok: bool, port: int)
  ensures !ok ==> port == 0
{
  if |text| == 0 {
    return false, 0;
  }
  var total := 0;
  for i := 0 to |text| {
    if !('0' <= text[i] <= '9') {
      return false, 0;
    }
    total := total * 10 + (text[i] as int - '0' as int);
  }
  return true, total;
}

method Main() {
  var ok1, port1 := TryParsePort("8080");
  var ok2, port2 := TryParsePort("abc");
  print ok1, " ", port1, " | ", ok2, " ", port2, "\n";
}
