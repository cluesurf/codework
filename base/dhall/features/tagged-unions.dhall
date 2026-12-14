-- Tagged unions pair each discriminant tag with its variant payload.
let Shape =
      < Circle : { radius : Natural }
      | Rect : { width : Natural, height : Natural }
      >

let areaScaled
    : Shape -> Natural
    = \(shape : Shape) ->
        merge
          { Circle = \(c : { radius : Natural }) -> 314159 * c.radius * c.radius
          , Rect = \(r : { width : Natural, height : Natural }) -> 100000 * r.width * r.height
          }
          shape

let _ = assert : areaScaled (Shape.Circle { radius = 2 }) === 1256636

let _ = assert : areaScaled (Shape.Rect { width = 3, height = 4 }) === 1200000

in  { Shape, areaScaled }
