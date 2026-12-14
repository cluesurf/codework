makeAdder := method(step,
    block(value, value + step) setIsActivatable(true)
)

addFive := makeAdder(5)
addFive(7) println            // 12
makeAdder(10) call(3) println // 13
