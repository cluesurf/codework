module Bounds {
  bindingset[value, low, high]
  int clamp(int value, int low, int high) {
    value < low and result = low
    or
    value > high and result = high
    or
    value >= low and value <= high and result = value
  }
}

select Bounds::clamp(-5, 0, 10), Bounds::clamp(4, 0, 10), Bounds::clamp(25, 0, 10)
