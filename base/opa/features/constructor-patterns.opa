type Dimensions = { float width, float height }
type Shape = { float circle } or { Dimensions rect }

function float area(Shape shape) {
  match (shape) {
    case { circle: radius }: 3.141592653589793 * radius * radius
    case { rect: { width: w, height: h } }: w * h
  }
}

println("{area({ rect: { width: 3.0, height: 4.0 } })}");
println("{area({ circle: 2.0 })}");
