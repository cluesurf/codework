unit Shapes {
  export public type Shape =
    | Circle Float
    | Rect Float Float;

  export public area : Shape -> Float =
    lambda shape.
      match shape {
        Circle r => @fmul 3.141592653589793 (@fmul r r),
        Rect w h => @fmul w h
      };

  export public unit_circle : Float = area (Circle 1.0);
  export public box_area : Float = area (Rect 3.0 4.0);
}
