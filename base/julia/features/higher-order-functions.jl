function apply_twice(operation::Function, value::Int)::Int
    return operation(operation(value))
end

println(apply_twice(x -> x + 3, 4))
println(apply_twice(x -> x * 2, 3))
