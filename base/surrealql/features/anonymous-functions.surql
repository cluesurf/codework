DEFINE FUNCTION fn::make_adder($step: int) {
  RETURN |$value: int| $value + $step;
};

LET $add_five = fn::make_adder(5);
RETURN $add_five(7);
