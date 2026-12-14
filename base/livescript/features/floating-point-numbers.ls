circle-area = (radius) ->
  3.141592653589793 * radius * radius

area = circle-area 2.5
inf = 1.0 / 0.0
nan = 0.0 / 0.0
console.log area, inf, nan != nan
