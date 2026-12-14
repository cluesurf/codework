class Nick {
  const text: string
  constructor(value: string) ensures text == value { text := value; }
}

method FindNick(id: int) returns (nick: Nick?)
  ensures id == 1 ==> nick != null && nick.text == "ada"
  ensures id != 1 ==> nick == null
{
  if id == 1 {
    nick := new Nick("ada");
  } else {
    nick := null;
  }
}

method NickLength(id: int) returns (len: int)
{
  var nick: Nick? := FindNick(id);
  if nick == null {
    return 0;
  }
  return |nick.text|;
}

method Main() {
  var a := NickLength(1);
  var b := NickLength(9);
  print a, ", ", b, "\n";
}
