let wrappedAdd : Nat8 = (250 : Nat8) +% (10 : Nat8);
let wrappedSub : Nat8 = (2 : Nat8) -% (5 : Nat8);

assert (wrappedAdd == 4);
assert (wrappedSub == 253);
