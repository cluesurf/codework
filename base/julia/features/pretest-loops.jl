function halvings(number::Int)::Int
    steps = 0
    while number > 1
        number ÷= 2
        steps += 1
    end
    return steps
end

println("halvings(16) -> ", halvings(16))
println("halvings(1) -> ", halvings(1))
