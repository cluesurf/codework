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
  circle = area ('Circle 2.0),
  rect = area ('Rect { width = 3.0, height = 4.0 }),
}
