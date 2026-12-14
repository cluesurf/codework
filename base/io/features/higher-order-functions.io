applyTwice := method(operation, value,
    operation call(operation call(value))
)

applyTwice(block(x, x + 3), 4) println // 10
applyTwice(block(x, x * 2), 3) println // 12
