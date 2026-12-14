add_one(value::Int)::Int = value + 1
square(value::Int)::Int = value * value

function apply_all(operations::Vector{Function}, initial::Int)::Int
    current = initial
    for operation in operations
        current = operation(current)
    end
    return current
end

println("apply_all -> ", apply_all(Function[add_one, square], 3))
