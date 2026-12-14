bindingset[radius]
float circleArea(float radius) {
  result = 3.141592653589793 * radius * radius
}

from float area, float posInf, float nanVal
where
  area = circleArea(2.5) and
  posInf = 1.0 / 0.0 and
  nanVal = 0.0 / 0.0
select area, posInf, nanVal
