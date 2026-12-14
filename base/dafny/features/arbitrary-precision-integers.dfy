function Pow2(exp: nat): nat
  decreases exp
{
  if exp == 0 then 1 else 2 * Pow2(exp - 1)
}

function Factorial(n: nat): nat
  decreases n
{
  if n == 0 then 1 else n * Factorial(n - 1)
}

method Main() {
  var bigPow := Pow2(100);
  var bigFact := Factorial(30);
  expect bigPow == 1267650600228229401496703205376;
  expect bigFact == 265252859812191058636308480000000;
  print bigPow, "\n", bigFact, "\n";
}
