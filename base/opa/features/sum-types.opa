type Rect = { float width, float height }
type Shape = { float circle } or { Rect rectangle }

function float area(Shape shape) {
  match (shape) {
    case { circle: radius }: 3.141592653589793 * radius * radius
    case { rectangle: rect }: rect.width * rect.height
  }
}

println("{area({ circle: 2.0 })}");
println("{area({ rectangle: { width: 3.0, height: 4.0 } })}");
