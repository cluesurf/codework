function in_range(score::Real)::Bool
    return 0 < score <= 100
end

for sample in (50, 0, 100)
    println("in_range($sample) -> ", in_range(sample))
end
