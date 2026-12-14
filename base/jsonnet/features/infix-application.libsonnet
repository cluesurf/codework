// Jsonnet applies built-in operators (%, ==, +, in) in infix position;
// user-defined binary functions like divides(a, b) use standard call syntax.
local divides(divisor, dividend) =
  dividend % divisor == 0;

{
  divides:: divides,
  threeDividesTwelve: divides(3, 12),   // true (12 % 3 == 0)
  fiveDividesTwelve: divides(5, 12),    // false (12 % 5 == 2)
  infixModulo: 12 % 3 == 0,             // true
}
