struct Node
    left::Union{Node, Nothing}
    right::Union{Node, Nothing}
end

function make_tree(depth::Int)::Node
    if depth == 0
        return Node(nothing, nothing)
    end
    return Node(make_tree(depth - 1), make_tree(depth - 1))
end

function check_tree(node::Node)::Int
    if node.left === nothing || node.right === nothing
        return 1
    end
    return 1 + check_tree(node.left) + check_tree(node.right)
end

function main()
    requested = length(ARGS) >= 1 ? parse(Int, ARGS[1]) : 14
    min_depth = 4
    effective_max = max(min_depth + 2, requested)
    stretch_depth = effective_max + 1

    println("stretch tree of depth $stretch_depth\t check: $(check_tree(make_tree(stretch_depth)))")

    long_lived = make_tree(effective_max)

    for depth in min_depth:2:effective_max
        iterations = 1 << (effective_max - depth + min_depth)
        total = 0
        for _ in 1:iterations
            total += check_tree(make_tree(depth))
        end
        println("$iterations\t trees of depth $depth\t check: $total")
    end

    println("long lived tree of depth $effective_max\t check: $(check_tree(long_lived))")
end

main()
