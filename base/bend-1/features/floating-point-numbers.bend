def circle_area(radius):
  return 3.1415927 * radius * radius

def main:
  area = circle_area(2.5)
  pos_inf = 1.0 / 0.0
  not_a_number = 0.0 / 0.0
  return (area, pos_inf, not_a_number)
