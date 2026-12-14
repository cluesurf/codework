import Char "mo:base/Char";
import Iter "mo:base/Iter";

let badge : Text = "\u{03BB} \u{1F680}";
let scalars : [Nat32] = Iter.toArray(
  Iter.map<Char, Nat32>(badge.chars(), Char.toNat32)
);

assert (badge == "λ 🚀");
assert (scalars == [0x03BB, 0x0020, 0x1F680]);
