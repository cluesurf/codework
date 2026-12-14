clamp : (Int, Int, Int) ->{} Int
clamp(value, low, high) = {
  if value < low then {
    low
  } else if value > high then {
    high
  } else {
    value
  }
}
