module patterns.exhaustive
exports { @next_light }
imports { }
digest "0000000000000000"

enum TTrafficLight { Red, Yellow, Green }

// All three variants handled explicitly with no wildcard fallback
fn @next_light(light: TTrafficLight) -> TTrafficLight {
bb0:
  %next: TTrafficLight = match %light {
    TTrafficLight::Red => enum.new TTrafficLight::Green { }
    TTrafficLight::Yellow => enum.new TTrafficLight::Red { }
    TTrafficLight::Green => enum.new TTrafficLight::Yellow { }
  }
  ret %next
}
