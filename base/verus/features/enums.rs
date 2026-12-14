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
        light == TrafficLight::Red ==> next == TrafficLight::Green,
        light == TrafficLight::Green ==> next == TrafficLight::Yellow,
        light == TrafficLight::Yellow ==> next == TrafficLight::Red,
{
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
