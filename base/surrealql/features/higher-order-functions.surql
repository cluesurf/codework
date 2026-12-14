DEFINE FUNCTION fn::apply_twice($fn: any, $value: int) -> int {
  RETURN $fn($fn($value));
};

RETURN fn::apply_twice(|$x: int| $x + 3, 4);
