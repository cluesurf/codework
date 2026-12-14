let TrafficLight = [| 'Red, 'Yellow, 'Green |] in
let next_light : TrafficLight -> TrafficLight = match {
  'Red => 'Green,
  'Green => 'Yellow,
  'Yellow => 'Red,
}
in
{
  after_red = next_light 'Red,
  after_green = next_light 'Green,
  after_yellow = next_light 'Yellow,
}
