function divide_with_remainder(dividend::Int, divisor::Int)::Tuple{Int, Int}
    return divrem(dividend, divisor)
end

quotient, remainder = divide_with_remainder(17, 5)
println("quotient=$quotient, remainder=$remainder")
