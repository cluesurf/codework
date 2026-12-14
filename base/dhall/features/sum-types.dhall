-- Algebraic sum types combine distinct tagged variants into one closed type.
let Shape = < Circle : Natural | Rectangle : { width : Natural, height : Natural } >

-- Scaled by 100000 because Dhall provides arithmetic on Natural, not Double.
let areaScaled
    : Shape -> Natural
    = \(shape : Shape) ->
        merge
          { Circle = \(radius : Natural) -> 314159 * radius * radius
          , Rectangle =
              \(rect : { width : Natural, height : Natural }) ->
                100000 * rect.width * rect.height
          }
          shape

let _ = assert : areaScaled (Shape.Circle 2) === 1256636

let _ = assert : areaScaled (Shape.Rectangle { width = 3, height = 4 }) === 1200000

in  { Shape, areaScaled }
