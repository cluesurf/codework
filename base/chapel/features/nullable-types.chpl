class Nick {
  var text: string;
}

proc findNick(id: int): owned Nick? {
  if id == 1 then return new owned Nick("ada");
  return nil;
}

proc nickLength(id: int): int {
  const nick = findNick(id);
  if nick == nil {
    return 0;
  }
  return nick!.text.size;
}

assert(nickLength(1) == 3);
assert(nickLength(9) == 0);
writeln(nickLength(1), " ", nickLength(9));
