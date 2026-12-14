circleArea = (radius) ->
  3.141592653589793 * radius * radius

inf = 1.0 / 0.0
nan = 0.0 / 0.0
console.log circleArea(2.5), inf, nan isnt nan
