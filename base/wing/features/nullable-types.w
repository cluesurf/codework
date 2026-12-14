let findNick = (id: num): str? => {
  if id == 1 {
    return "ada";
  }
  return nil;
};

let nickLength = (id: num): num => {
  if let nick = findNick(id) {
    return nick.length;
  }
  return 0;
};

assert(nickLength(1) == 3);
assert(nickLength(9) == 0);
