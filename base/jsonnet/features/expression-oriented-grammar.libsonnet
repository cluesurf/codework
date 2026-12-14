// Every conditional in Jsonnet is an expression yielding a value directly.
local parity(number) =
  local label = if number % 2 == 0 then 'even' else 'odd';
  label;

{
  parity:: parity,
  four: parity(4),    // "even"
  seven: parity(7),   // "odd"
}
