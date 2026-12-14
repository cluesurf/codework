local makeAdder(offset) =
  function(value) value + offset;

local addSeven = makeAdder(7);
local addTen = makeAdder(10);

{
  sevenPlusFive: addSeven(5),   // 12
  tenPlusFive: addTen(5),       // 15
}
