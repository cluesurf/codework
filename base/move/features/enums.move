module demo::enums {
    public enum TrafficLight has copy, drop {
        Red,
        Yellow,
        Green,
    }

    public fun next_light(light: TrafficLight): TrafficLight {
        match (light) {
            TrafficLight::Red => TrafficLight::Green,
            TrafficLight::Green => TrafficLight::Yellow,
            TrafficLight::Yellow => TrafficLight::Red,
        }
    }

    #[test]
    fun test_enums() {
        assert!(next_light(TrafficLight::Red) == TrafficLight::Green, 0);
        assert!(next_light(TrafficLight::Green) == TrafficLight::Yellow, 1);
        assert!(next_light(TrafficLight::Yellow) == TrafficLight::Red, 2);
    }
}
