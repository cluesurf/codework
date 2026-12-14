unit Traffic {
  export public type TrafficLight =
    | Red
    | Yellow
    | Green;

  -- All three variants handled with no wildcard; omitting any is a compile error.
  export public next_light : TrafficLight -> TrafficLight =
    lambda light.
      match light {
        Red => Green,
        Green => Yellow,
        Yellow => Red
      };
}
