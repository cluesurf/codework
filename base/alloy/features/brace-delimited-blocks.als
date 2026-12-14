open util/integer

fun clamp[value, low, high: Int]: Int {
  value < low implies low
  else (value > high implies high else value)
}

pred checkClamp {
  clamp[-5, 0, 10] = 0
  clamp[20, 0, 10] = 10
  clamp[7, 0, 10] = 7
}

run checkClamp for 6 Int
