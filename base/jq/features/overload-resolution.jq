def describe($value):
  if ($value | type) == "number" then "int: \($value)"
  elif ($value | type) == "string" then "text: \($value)"
  else "other: \($value)"
  end;

def describe($first; $second):
  "pair: \($first + $second)";

[describe(7), describe("Ada"), describe(3; 4)]
