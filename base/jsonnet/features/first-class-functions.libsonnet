local addOne(value) = value + 1;
local square(value) = value * value;

local applyAll(operations, initial) =
  std.foldl(function(current, operation) operation(current), operations, initial);

{
  result: applyAll([addOne, square], 3),   // 16 (3 -> 4 -> 16)
}
