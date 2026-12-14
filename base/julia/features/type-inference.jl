function sum_doubled()
    values = [1, 2, 3]
    doubled = [value * 2 for value in values]
    total = sum(doubled)
    return (doubled, total, typeof(doubled))
end

doubled, total, inferred_type = sum_doubled()
println("doubled=$doubled, total=$total, type=$inferred_type")
