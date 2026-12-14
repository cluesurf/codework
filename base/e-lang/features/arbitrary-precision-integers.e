def factorial(n :int) :int {
    var acc := 1
    for k in 2..n {
        acc *= k
    }
    return acc
}

println(2 ** 100)
println(factorial(30))
