-- Untyped helper returning `any` crosses into a typed `int` function
DEFINE FUNCTION fn::load_raw($flag: bool) -> any {
  RETURN IF $flag { 21 } ELSE { "bad" };
};

DEFINE FUNCTION fn::double_count($n: int) -> int {
  RETURN $n * 2;
};

LET $valid = fn::double_count(fn::load_raw(true));
RETURN $valid;
