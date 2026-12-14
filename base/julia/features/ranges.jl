function sum_even_range(start_value::Int, stop_value::Int, step_value::Int)::Int
    progression = start_value:step_value:stop_value
    return sum(progression)
end

println("sum_even_range(2, 10, 2) -> ", sum_even_range(2, 10, 2))
