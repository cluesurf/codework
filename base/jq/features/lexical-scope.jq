10 as $base
| def addBase($x): $x + $base;
  def caller:
    100 as $base
    | addBase(5);
  caller
