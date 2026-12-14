String describe(int value) {
    return "int: ${value}"
}

String describe(String value) {
    return "text: ${value}"
}

String describe(int first, int second) {
    return "pair: ${first + second}"
}

assert describe(42) == 'int: 42'
assert describe('hi') == 'text: hi'
assert describe(3, 4) == 'pair: 7'
println([describe(42), describe('hi'), describe(3, 4)])
