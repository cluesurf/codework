let small : Int8 = 127;
let port : Nat16 = 65_535;
let counter : Int64 = 1_000_000_000_000;

let int8Bytes : Nat = 1;
let nat16Bytes : Nat = 2;
let int64Bytes : Nat = 8;

assert (small == 127 and int8Bytes == 1);
assert (port == 65535 and nat16Bytes == 2);
assert (counter == 1_000_000_000_000 and int64Bytes == 8);
