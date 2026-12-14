let Shape = [|
  'Circle Number,
  'Rect { width : Number, height : Number },
|]
in
let area : Shape -> Number = match {
  'Circle radius => 3.141592653589793 * radius * radius,
  'Rect { width, height } => width * height,
}
in
{
  rect_area = area ('Rect { width = 3, height = 4 }),
  circle_area = area ('Circle 2),
}
