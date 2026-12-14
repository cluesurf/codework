function bump_slot!(counts::Vector{Int}, get_index::Function)::Vector{Int}
    counts[get_index()] += 5
    return counts
end

call_counter = Ref(0)
counts = [10, 20]
bump_slot!(counts, () -> (call_counter[] += 1; 2))

println("counts -> ", counts, ", calls -> ", call_counter[])
