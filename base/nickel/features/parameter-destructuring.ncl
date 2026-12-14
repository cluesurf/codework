let abs = fun number =>
  if number < 0 then -number else number
in
let manhattan = fun { x, y } =>
  abs x + abs y
in
{
  first = manhattan { x = -3, y = 4 },
  second = manhattan { x = 0, y = 5 },
}
