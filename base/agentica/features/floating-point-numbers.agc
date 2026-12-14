def circle_area(radius: Float) -> Float
  3.141592653589793 * radius * radius
end

def main() -> Void
  area = circle_area(2.5)
  inf = 1.0 / 0.0
  nan = 0.0 / 0.0
  puts("area=#{area}, inf=#{inf}, nan_self_eq=#{nan == nan}")
end
