base_offset = 10

add_base(value::Int)::Int = value + base_offset

function run_with_shadowed_local()::Int
    base_offset = 100
    return add_base(5)
end

println("run_with_shadowed_local() -> ", run_with_shadowed_local())
