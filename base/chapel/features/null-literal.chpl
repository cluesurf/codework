class Nickname {
  var text: string;
}

proc display_name(nickname: borrowed Nickname?): string {
  if nickname == nil {
    return "guest";
  }
  return nickname!.text;
}

var absent: owned Nickname? = nil;
var present: owned Nickname? = new owned Nickname("Ada");

assert(display_name(absent) == "guest");
assert(display_name(present) == "Ada");
writeln(display_name(absent));
writeln(display_name(present));
