let Point2D = { x : Number, y : Number } in
let abs : Number -> Number = fun value =>
  if value < 0 then -value else value
in
let manhattan : Point2D -> Number = fun point =>
  abs point.x + abs point.y
in
{
  distance = manhattan { x = 3.0, y = 4.0 },
}
