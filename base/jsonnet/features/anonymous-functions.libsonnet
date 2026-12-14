local makeAdder(step) =
  function(value) value + step;

local addFive = makeAdder(5);

{
  fivePlusSeven: addFive(7),          // 12
  tenPlusThree: makeAdder(10)(3),     // 13
}
