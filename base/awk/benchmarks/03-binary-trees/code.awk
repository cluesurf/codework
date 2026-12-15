function make_tree(depth,    id) {
    id = ++TREE_NEXT_ID
    if (depth > 0) {
        TREE_LEFT[id] = make_tree(depth - 1)
        TREE_RIGHT[id] = make_tree(depth - 1)
    } else {
        TREE_LEFT[id] = 0
        TREE_RIGHT[id] = 0
    }
    return id
}

function check_tree(id) {
    if (TREE_LEFT[id] == 0) {
        return 1
    }
    return 1 + check_tree(TREE_LEFT[id]) + check_tree(TREE_RIGHT[id])
}

function run_binary_trees(requested_depth,    min_depth, max_depth, stretch_depth, stretch_id, stretch_check, long_id, depth, iterations, total_check, iter, tmp_id, out) {
    delete TREE_LEFT
    delete TREE_RIGHT
    TREE_NEXT_ID = 0

    min_depth = 4
    max_depth = requested_depth
    if (max_depth < min_depth + 2) {
        max_depth = min_depth + 2
    }
    stretch_depth = max_depth + 1
    stretch_id = make_tree(stretch_depth)
    stretch_check = check_tree(stretch_id)
    out = sprintf("stretch tree of depth %d\t check: %.0f\n", stretch_depth, stretch_check)

    delete TREE_LEFT
    delete TREE_RIGHT
    TREE_NEXT_ID = 0
    long_id = make_tree(max_depth)
    long_keep = TREE_NEXT_ID

    for (depth = min_depth; depth <= max_depth; depth += 2) {
        iterations = 2 ^ (max_depth - depth + min_depth)
        total_check = 0
        for (iter = 1; iter <= iterations; iter++) {
            TREE_NEXT_ID = long_keep
            tmp_id = make_tree(depth)
            total_check += check_tree(tmp_id)
        }
        out = out sprintf("%.0f\t trees of depth %d\t check: %.0f\n", iterations, depth, total_check)
    }
    out = out sprintf("long lived tree of depth %d\t check: %.0f", max_depth, check_tree(long_id))
    return out
}
