unit Bounds {
  export public clamp : Int -> Int -> Int -> Int =
    lambda value. lambda low. lambda high. {
      if @lt value low {
        low
      } else if @gt value high {
        high
      } else {
        value
      }
    };

  export public clamped : Int = clamp 120 0 100;
}
