function threaded_sum(left::Vector{Int}, right::Vector{Int})::Int
    partials = Vector{Int}(undef, 2)
    first_task = Threads.@spawn (partials[1] = sum(left))
    second_task = Threads.@spawn (partials[2] = sum(right))
    wait(first_task)
    wait(second_task)
    return partials[1] + partials[2]
end

println("threaded_sum -> ", threaded_sum([1, 2, 3], [4, 5, 6]))
