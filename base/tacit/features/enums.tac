unit Signals {
  export public type TrafficLight =
    | Red
    | Yellow
    | Green;

  export public next_light : TrafficLight -> TrafficLight =
    lambda light.
      match light {
        Red => Green,
        Green => Yellow,
        Yellow => Red
      };
}
