import Nat32 "mo:base/Nat32";

let leftShift : Int32 = (3 : Int32) << 2;
let arithmeticRight : Int32 = (-16 : Int32) >> 2;
let logicalRight : Nat32 = Nat32.fromIntWrap(-16) >> 2;

assert (leftShift == 12);
assert (arithmeticRight == -4);
assert (logicalRight == 1_073_741_820);
