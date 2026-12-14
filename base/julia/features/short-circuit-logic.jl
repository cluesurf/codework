function safe_divides(divisor::Int, dividend::Int)::Bool
    return divisor != 0 && (dividend % divisor == 0)
end

probe_count = Ref(0)
function probe_side_effect()::Bool
    probe_count[] += 1
    return true
end

println("safe_divides(0, 10) -> ", safe_divides(0, 10))
outcome = true || probe_side_effect()
println("short-circuit OR -> ", outcome, ", probe_count -> ", probe_count[])
