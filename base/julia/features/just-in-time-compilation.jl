using InteractiveUtils

function sum_step(limit::Int)::Int
    total = 0
    for index in 1:limit
        total += index
    end
    return total
end

result = sum_step(100_000)
typed_ir = code_typed(sum_step, (Int,))

println("sum_step(100_000) -> ", result)
println("inferred return type -> ", typed_ir[1].second)
