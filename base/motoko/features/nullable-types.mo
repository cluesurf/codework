func findNick(id : Nat) : ?Text {
  if (id == 1) { ?"ada" } else { null }
};

func nickLength(id : Nat) : Nat {
  switch (findNick(id)) {
    case (?nick) { nick.size() };
    case (null) { 0 };
  }
};

assert (nickLength(1) == 3);
assert (nickLength(9) == 0);
