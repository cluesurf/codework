module [Point, unpack_demo]

Point : { x : I64, y : I64 }

unpack_demo : Point, (Str, I64) -> Str
unpack_demo = |point, pair|
    { x, y } = point
    (name, score) = pair
    "$(name):$(Num.to_str(score))@($(Num.to_str(x)),$(Num.to_str(y)))"

expect unpack_demo({ x: 3, y: 4 }, ("Ada", 42)) == "Ada:42@(3,4)"
