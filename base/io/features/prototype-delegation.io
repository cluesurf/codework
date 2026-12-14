vehicle := Object clone do(
    wheels := 4
    describe := method(
        wheels asString .. " wheels"
    )
)

bike := vehicle clone do(
    wheels := 2
)

bike describe println    // 2 wheels
vehicle describe println // 4 wheels
