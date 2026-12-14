addOne := block(x, x + 1)
square := block(x, x * x)

applyAll := method(operations, initial,
    result := initial
    operations foreach(operation,
        result = operation call(result)
    )
    result
)

pipeline := list(addOne, square)
applyAll(pipeline, 3) println // 16
