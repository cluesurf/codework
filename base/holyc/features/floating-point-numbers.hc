F64 CircleArea(F64 radius)
{
  return 3.141592653589793 * radius * radius;
}

F64 area = CircleArea(2.5);
F64 pos_inf = 1.0 / 0.0;
F64 nan_val = 0.0 / 0.0;
"area=%.15f inf=%f nan_neq=%d\n", area, pos_inf, nan_val != nan_val;
