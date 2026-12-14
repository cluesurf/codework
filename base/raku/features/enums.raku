enum TrafficLight <Red Yellow Green>;

sub nextLight(TrafficLight $light --> TrafficLight) {
    given $light {
        when Red    { Green }
        when Green  { Yellow }
        when Yellow { Red }
    }
}

say nextLight(Red);
say nextLight(Green);
say nextLight(Yellow);
