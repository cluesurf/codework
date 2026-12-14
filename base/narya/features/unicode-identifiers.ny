def circleArea (radius : Float) : Float :=
  let π : Float := 3.14159 in
  let δ : Float := mulFloat radius radius in
  mulFloat π δ
