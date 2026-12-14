function dynamic_sequence()::Vector{Int}
    slot = 10
    first_result = slot + 5
    slot = "ten"
    second_result = length(slot)
    return [first_result, second_result]
end

println(dynamic_sequence())
