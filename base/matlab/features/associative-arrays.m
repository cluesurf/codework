% Native dictionary (R2022b+) maps string keys to values with O(1) lookup
scores = dictionary(["ada", "lin", "sam"], [95, 88, 91]);
scores("lin") = 92;

assert(scores("lin") == 92);
assert(scores("ada") == 95);
assert(scores("sam") == 91);
