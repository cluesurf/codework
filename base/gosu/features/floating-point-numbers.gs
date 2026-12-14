function circleArea(radius : double) : double {
  return 3.141592653589793 * radius * radius
}

var area = circleArea(2.5)
var posInf = 1.0 / 0.0
var notANumber = 0.0 / 0.0

print("area=${area}")
print("inf=${posInf} isInfinite=${Double.isInfinite(posInf)}")
print("isNaN=${Double.isNaN(notANumber)} selfEqual=${notANumber == notANumber}")
