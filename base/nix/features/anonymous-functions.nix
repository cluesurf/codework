let
  makeAdder = step: (x: x + step);
  addFive = makeAdder 5;
in
assert addFive 7 == 12;
assert makeAdder 10 3 == 13;
{
  inherit makeAdder;
  twelve = addFive 7;
  thirteen = makeAdder 10 3;
}
