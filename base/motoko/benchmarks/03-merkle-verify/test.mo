import Code "code";

let leaf0 : Nat64 = 0x1111111111111111;
let leaf1 : Nat64 = 0x2222222222222222;
let leaf2 : Nat64 = 0x3333333333333333;
let leaf3 : Nat64 = 0x4444444444444444;

let leftBranch = Code.hashPair(leaf0, leaf1);
let rightBranch = Code.hashPair(leaf2, leaf3);
let expectedRoot = Code.hashPair(leftBranch, rightBranch);

assert (Code.verify(expectedRoot, leaf2, [leaf3, leftBranch], 2) == true);
assert (Code.verify(expectedRoot, leaf2, [leaf3, leftBranch], 3) == false);
assert (Code.verify(expectedRoot, leaf1, [leaf3, leftBranch], 2) == false);
