import Char "mo:base/Char";
import Nat32 "mo:base/Nat32";

// Motoko natively supports decimal and hexadecimal (0x) integer literals;
// binary and octal digits are parsed cleanly with an explicit base.
func parseRadix(digits : Text, base : Nat) : Nat {
  var value : Nat = 0;
  for (ch in digits.chars()) {
    let digit = Nat32.toNat(Char.toNat32(ch) - Char.toNat32('0'));
    value := value * base + digit;
  };
  value
};

let decimal : Nat = 42;
let hexadecimal : Nat = 0x2A;
let binary : Nat = parseRadix("101010", 2);
let octal : Nat = parseRadix("52", 8);

assert (decimal == 42 and hexadecimal == 42);
assert (binary == 42 and octal == 42);
