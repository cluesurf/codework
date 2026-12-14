function make_adder(offset::Int)
    return value -> value + offset
end

add_seven = make_adder(7)
add_ten = make_adder(10)

println("add_seven(5) -> ", add_seven(5))
println("add_ten(5) -> ", add_ten(5))
