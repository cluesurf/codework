def applyTwice(func, value :int) :int {
    return func(func(value))
}

println(applyTwice(fn x { x + 3 }, 4))
