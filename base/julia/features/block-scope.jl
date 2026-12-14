function block_scope_demo()::Tuple{Int, Int}
    total = 10
    inner_total = let total = 25
        total
    end
    return (inner_total, total)
end

println("block_scope_demo() -> ", block_scope_demo())
