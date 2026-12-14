-- Record types are exact and closed; passing an extra field z fails typecheck.
let Point2D = { x : Natural, y : Natural }

let sumPoint
    : Point2D -> Natural
    = \(p : Point2D) -> p.x + p.y

let validPoint : Point2D = { x = 3, y = 4 }

let _ = assert : sumPoint validPoint === 7

-- Rejected at typecheck time due to excess field z:
-- let invalid = sumPoint { x = 3, y = 4, z = 5 }

in  { Point2D, sumPoint, result = sumPoint validPoint }
