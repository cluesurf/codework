import std/options

{.push overflowChecks: on.}
proc checkedAdd(a, b: uint8): Option[uint8] =
  if b > high(uint8) - a:
    none(uint8)
  else:
    some(a + b)
{.pop.}

echo checkedAdd(200'u8, 50'u8)
echo checkedAdd(250'u8, 10'u8)
