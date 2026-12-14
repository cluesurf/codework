function repeat_times(action::Function, count::Int)::Vector{Int}
    return [action(index) for index in 0:(count - 1)]
end

doubled = repeat_times(3) do index
    index * 2
end

empty_list = repeat_times(0) do index
    index
end

println("repeat_times(3) -> ", doubled)
println("repeat_times(0) -> ", empty_list)
