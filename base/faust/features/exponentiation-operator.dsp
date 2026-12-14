// FAUST provides `^` as its dedicated exponentiation operator (equivalent to `pow`).
// Because `-(x)` is partial subtraction in FAUST, write `0 - (2 ^ 2)` to negate a power.
nestedPower = 2 ^ (3 ^ 2);     // 2 ^ 9 = 512
threeToFour = 3 ^ 4;           // 81
negatedPower = 0 - (2 ^ 2);    // -4
squaredNegative = (-2) ^ 2;    // 4

process = nestedPower, threeToFour, negatedPower, squaredNegative;
