re 0.1 compact
unit @signals

type @TrafficLight = union {
  red,
  yellow,
  green
}

fn @next_light(%light: @TrafficLight) -> @TrafficLight {
  return match %light {
    red => @TrafficLight.green
    green => @TrafficLight.yellow
    yellow => @TrafficLight.red
  }
}
