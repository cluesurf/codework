use vstd::prelude::*;

verus! {

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TrafficLight {
    Red,
    Yellow,
    Green,
}

pub fn next_light(light: TrafficLight) -> (next: TrafficLight)
    ensures
        next != light,
{
    // Omitting any variant fails exhaustiveness checking at compile time (E0004).
    match light {
        TrafficLight::Red => TrafficLight::Green,
        TrafficLight::Green => TrafficLight::Yellow,
        TrafficLight::Yellow => TrafficLight::Red,
    }
}

} // verus!

fn main() {
    assert_eq!(next_light(TrafficLight::Red), TrafficLight::Green);
    assert_eq!(next_light(TrafficLight::Green), TrafficLight::Yellow);
    assert_eq!(next_light(TrafficLight::Yellow), TrafficLight::Red);
}
