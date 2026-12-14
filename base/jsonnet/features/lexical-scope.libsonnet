local base = 10;
local addBase(value) = value + base;

local caller() =
  local base = 100;
  addBase(5);

{
  // Resolves base from addBase's defining scope (10), not caller's local (100).
  result: caller(),   // 15
}
