function make_adder(step::Int)
    return value -> value + step
end

add_five = make_adder(5)
println("add_five(7) -> ", add_five(7))
println("make_adder(10)(3) -> ", make_adder(10)(3))
