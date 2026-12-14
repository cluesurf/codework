import Char "mo:base/Char";

let letter : Char = 'A';
let omega : Char = 'Ω';

let letterCode : Nat32 = Char.toNat32(letter);
let omegaCode : Nat32 = Char.toNat32(omega);

assert (letterCode == 65);
assert (omegaCode == 937);
