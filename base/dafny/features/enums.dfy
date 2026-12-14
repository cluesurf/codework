datatype TrafficLight = Red | Yellow | Green

function NextLight(light: TrafficLight): TrafficLight
{
  match light
  case Red => Green
  case Green => Yellow
  case Yellow => Red
}

method Main() {
  assert NextLight(Red) == Green;
  assert NextLight(Green) == Yellow;
  assert NextLight(Yellow) == Red;
  print NextLight(Red), ", ", NextLight(Green), ", ", NextLight(Yellow), "\n";
}
