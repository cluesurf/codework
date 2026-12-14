type Point = tuple[x, y: int]

let point: Point = (x: 3, y: 4)
let (x, y) = point
let (name, score) = ("Ada", 42)

echo x, " ", y
echo name, " ", score
