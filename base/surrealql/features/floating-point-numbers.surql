DEFINE FUNCTION fn::circle_area($radius: float) -> float {
  RETURN 3.141592653589793f * $radius * $radius;
};

LET $inf = 1.0f / 0.0f;
LET $nan = 0.0f / 0.0f;

RETURN {
  area: fn::circle_area(2.5f),
  infinity: $inf,
  nan_neq_self: $nan != $nan,
};
