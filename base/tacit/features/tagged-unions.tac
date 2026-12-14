unit Shapes {
  export public type Shape =
    | Circle Float
    | Rect Float Float;

  export public area : Shape -> Float =
    lambda shape.
      match shape {
        Circle radius => @fmul 3.141592653589793 (@fmul radius radius),
        Rect width height => @fmul width height
      };
}
