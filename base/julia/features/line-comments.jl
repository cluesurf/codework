# Doubles an integer input and returns the scaled value.
function double_value(number::Int)::Int
    return 2 * number # multiply input by two
end

println("double_value(6) -> ", double_value(6))
println("double_value(-3) -> ", double_value(-3))
