begin
  real rightGrouped, negatedPower;
  comment ALGOL 60 power operator (^) groups left-to-right unless parenthesized ;
  rightGrouped := 2 ^ (3 ^ 2);
  negatedPower := -(2 ^ 2);
  outreal(1, rightGrouped);
  outreal(1, negatedPower)
end
