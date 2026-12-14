let
  makeAdder =
    offset:
    value:
    value + offset;
  addSeven = makeAdder 7;
  addTen = makeAdder 10;
in
assert addSeven 5 == 12;
assert addTen 5 == 15;
{
  sevenPlusFive = addSeven 5;
  tenPlusFive = addTen 5;
}
