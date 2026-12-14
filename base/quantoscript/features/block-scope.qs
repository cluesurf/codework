func inspect_block_scope() {
    total = 10
    innerTotal = 0
    if true {
        total := 25
        innerTotal = total
    }
    return [innerTotal, total]
}

pair = inspect_block_scope()
print(pair[1])
print(pair[2])
