Closure<Integer> addOne = { int value -> value + 1 }
Closure<Integer> square = { int value -> value * value }

int applyAll(List<Closure<Integer>> operations, int seed) {
    return operations.inject(seed) { int current, Closure<Integer> fn -> fn(current) }
}

assert applyAll([addOne, square], 3) == 16
println applyAll([addOne, square], 3)
