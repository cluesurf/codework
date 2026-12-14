enum TrafficLight { Red, Yellow, Green }

fun nextLight[light: TrafficLight]: TrafficLight {
  light = Red implies Green
  else (light = Green implies Yellow else Red)
}

assert lightCycle {
  nextLight[Red] = Green
  nextLight[Green] = Yellow
  nextLight[Yellow] = Red
}

check lightCycle for 3
