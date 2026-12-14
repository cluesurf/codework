base := 10

addBase := block(x, x + base) setIsActivatable(true)

callWithLocalBase := method(x,
    base := 100
    addBase(x)
)

callWithLocalBase(5) println // 15
