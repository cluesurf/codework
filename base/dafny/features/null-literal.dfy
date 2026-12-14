class Nickname {
  const value: string

  constructor(text: string)
    ensures value == text
  {
    value := text;
  }
}

function DisplayName(nickname: Nickname?): string
  reads nickname
{
  if nickname == null then "guest" else nickname.value
}

method Main() {
  var absent: Nickname? := null;
  var present: Nickname? := new Nickname("Ada");
  assert DisplayName(absent) == "guest";
  assert DisplayName(present) == "Ada";
  print DisplayName(absent), ", ", DisplayName(present), "\n";
}
