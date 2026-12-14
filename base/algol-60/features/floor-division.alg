begin
  integer posFloor, negFloor;
  comment entier(x) rounds toward negative infinity ;
  posFloor := entier(7 / 2);
  negFloor := entier(-7 / 2);
  outinteger(1, posFloor);
  outinteger(1, negFloor)
end
