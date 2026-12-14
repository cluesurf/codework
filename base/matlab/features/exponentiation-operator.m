% MATLAB '^' binds tighter than unary '-' and associates left-to-right
rightGrouped = 2 ^ (3 ^ 2);
leftAssociative = 2 ^ 3 ^ 2;
negatedPower = -2 ^ 2;
threeToFour = 3 ^ 4;

assert(rightGrouped == 512);
assert(leftAssociative == 64);
assert(negatedPower == -4);
assert(threeToFour == 81);
