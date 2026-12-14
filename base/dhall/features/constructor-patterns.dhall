-- merge dispatches on the active constructor tag and unpacks its payload.
let Shape = < Circle : Natural | Rect : { w : Natural, h : Natural } >

let areaScaled
    : Shape -> Natural
    = \(shape : Shape) ->
        merge
          { Circle = \(r : Natural) -> 314159 * r * r
          , Rect = \(rect : { w : Natural, h : Natural }) -> 100000 * rect.w * rect.h
          }
          shape

let _ = assert : areaScaled (Shape.Rect { w = 3, h = 4 }) === 1200000

let _ = assert : areaScaled (Shape.Circle 2) === 1256636

in  { Shape, areaScaled }
