def divide($a; $b):
  if $b == 0 then error("DivisionByZero") else $a / $b end;

def safeDivide($a; $b):
  (divide($a; $b)?) // null;

[safeDivide(10; 2), safeDivide(10; 0)]
