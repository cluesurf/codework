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

function solve_trees(requested::Int)
    min_depth = 4
    effective_max = max(min_depth + 2, requested)
    stretch_depth = effective_max + 1

    stretch_check = check_tree(make_tree(stretch_depth))
    long_lived = make_tree(effective_max)

    depth_rows = Tuple{Int, Int, Int}[]
    for depth in min_depth:2:effective_max
        iterations = 1 << (effective_max - depth + min_depth)
        total = 0
        for _ in 1:iterations
            total += check_tree(make_tree(depth))
        end
        push!(depth_rows, (iterations, depth, total))
    end

    long_check = check_tree(long_lived)
    return (stretch_depth, stretch_check, depth_rows, effective_max, long_check)
end
