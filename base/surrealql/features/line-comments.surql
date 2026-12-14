-- Compute twice the supplied integer
DEFINE FUNCTION fn::double_value($n: int) -> int {
  RETURN $n * 2; -- multiply input by two
};

RETURN fn::double_value(21);
