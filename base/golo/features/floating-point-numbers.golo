module demo.FloatingPointNumbers

function circleArea = |radius| -> 3.141592653589793 * radius * radius

function main = |args| {
  let area = circleArea(2.5)
  let inf = 1.0 / 0.0
  let nan = 0.0 / 0.0
  println([area, inf, nan != nan])
}
