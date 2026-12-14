function sum_three(first::Int, second::Int, third::Int)::Int
    return first + second + third
end

numbers = [4, 5, 6]
println("sum_three(numbers...) -> ", sum_three(numbers...))
println("sum_three([10, -3, 2]...) -> ", sum_three([10, -3, 2]...))
