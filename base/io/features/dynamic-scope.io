scale := 2

scaled := method(value,
    value * call sender scale
)

withScaleTen := method(value,
    scale := 10
    scaled(value)
)

scaled(4) println       // 8
withScaleTen(4) println // 40
