unit Floats {
  export public circle_area : Float -> Float =
    lambda radius.
      @fmul 3.141592653589793 (@fmul radius radius);

  export public sample_area : Float = circle_area 2.5;
  export public pos_inf : Float = @fdiv 1.0 0.0;
  export public not_a_number : Float = @fdiv 0.0 0.0;
  export public nan_equals_self : Bool = @feq not_a_number not_a_number;
}
