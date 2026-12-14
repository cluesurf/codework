Vec2 := Object clone do(
    x ::= 0
    y ::= 0

    with := method(xValue, yValue,
        self clone setX(xValue) setY(yValue)
    )

    setSlot("+", method(other,
        Vec2 with(x + other x, y + other y)
    ))

    asString := method(
        "Vec2(#{x}, #{y})" interpolate
    )
)

sum := Vec2 with(1, 2) + Vec2 with(3, 4)
sum println // Vec2(4, 6)
