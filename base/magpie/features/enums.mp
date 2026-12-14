module signal.traffic
exports { @next_light }
imports { }
digest "0000000000000000"

enum TTrafficLight { Red, Yellow, Green }

fn @next_light(light: TTrafficLight) -> TTrafficLight {
bb0:
  %next: TTrafficLight = match %light {
    TTrafficLight::Red => enum.new TTrafficLight::Green { }
    TTrafficLight::Green => enum.new TTrafficLight::Yellow { }
    TTrafficLight::Yellow => enum.new TTrafficLight::Red { }
  }
  ret %next
}
