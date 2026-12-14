module demo.Clamp

function clamp = |value, low, high| {
  if value < low {
    return low
  } else if value > high {
    return high
  } else {
    return value
  }
}

function main = |args| {
  println(clamp(15, 0, 10))
}
