def circleArea (radius : Float) : Float :=
  let π := 3.14159
  let δ := radius * radius
  π * δ

def areaTwo : Float := circleArea 2.0
def areaOne : Float := circleArea 1.0
