let
  base = 10;
  addBase = x: x + base;
  caller =
    let
      base = 100;
    in
    {
      result = addBase 5;
      callerBase = base;
    };
in
assert caller.result == 15;
assert caller.callerBase == 100;
caller
