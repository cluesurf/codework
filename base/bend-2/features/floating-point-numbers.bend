def circle_area(+radius: F64) -> F64:
  3.141592653589793 * radius * radius

def main() -> F64 & F64 & Bool:
  area = circle_area(2.5)
  pos_inf = 1.0 / 0.0
  nan_val = 0.0 / 0.0
  is_nan = nan_val != nan_val
  (area, pos_inf, is_nan)
