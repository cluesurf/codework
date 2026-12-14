module [block_scope_demo]

block_scope_demo : {} -> (I64, I64)
block_scope_demo = |{}|
    total = 10
    inner_total =
        when 25 is
            total -> total
    (inner_total, total)

expect block_scope_demo({}) == (25, 10)
