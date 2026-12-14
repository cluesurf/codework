def circleArea($radius):
  3.141592653589793 * $radius * $radius;

{
  area: circleArea(2.5),
  overflow: (infinite | isinfinite),
  indeterminate: (nan | isnan),
  nanSelfEqual: (nan == nan)
}
