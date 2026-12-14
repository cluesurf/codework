module [Tree, make_tree, check_tree, run_depth]

Tree : [Leaf, Node(Tree, Tree)]

make_tree : U64 -> Tree
make_tree = |depth| {
    if depth == 0 {
        Leaf
    } else {
        Node(make_tree(depth - 1), make_tree(depth - 1))
    }
}

check_tree : Tree -> U64
check_tree = |node| {
    match node {
        Leaf => 1
        Node(left, right) => 1 + check_tree(left) + check_tree(right)
    }
}

run_depth : U64, U64 -> U64
run_depth = |depth, iterations| {
    var $total : U64 = 0
    var $i : U64 = 0
    while $i < iterations {
        tree = make_tree(depth)
        $total = $total + check_tree(tree)
        $i = $i + 1
    }
    $total
}
