int applyTwice(Closure<Integer> fn, int value) {
    return fn(fn(value))
}

assert applyTwice({ int x -> x + 3 }, 4) == 10
assert applyTwice({ int x -> x * 2 }, 3) == 12
println([applyTwice({ int x -> x + 3 }, 4), applyTwice({ int x -> x * 2 }, 3)])
