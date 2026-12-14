unit Geometry {
  export public type Shape =
    | Circle Float
    | Rectangle Float Float;

  export public area : Shape -> Float =
    lambda shape.
      match shape {
        Circle radius => @fmul 3.141592653589793 (@fmul radius radius),
        Rectangle width height => @fmul width height
      };

  export public circle_area : Float = area (Circle 2.0);
  export public rect_area : Float = area (Rectangle 3.0 4.0);
}
