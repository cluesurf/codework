import Nat8 "mo:base/Nat8";

// Standard + on fixed-width Nat8 is checked by default and traps on overflow.
let directSum : Nat8 = (200 : Nat8) + (50 : Nat8);

func checkedAdd(left : Nat8, right : Nat8) : ?Nat8 {
  let wide : Nat = Nat8.toNat(left) + Nat8.toNat(right);
  if (wide <= 255) {
    ?Nat8.fromNat(wide)
  } else {
    null
  }
};

assert (directSum == 250);
assert (checkedAdd(200, 50) == ?250);
assert (checkedAdd(250, 10) == null);
