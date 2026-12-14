fun circle-area(radius :: Roughnum) -> Roughnum:
  ~3.141592653589793 * (radius * radius)
end

area = circle-area(~2.5)

check:
  num-is-roughnum(area) is true
  area is%(num-within(0.000001)) ~19.634954084936208
  (~1.0 / ~0.0) raises "Division by zero"
end
