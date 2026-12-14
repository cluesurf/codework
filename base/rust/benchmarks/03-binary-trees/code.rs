pub struct Node {
    left: Option<Box<Node>>,
    right: Option<Box<Node>>,
}

pub fn make_tree(depth: u32) -> Box<Node> {
    if depth == 0 {
        Box::new(Node {
            left: None,
            right: None,
        })
    } else {
        Box::new(Node {
            left: Some(make_tree(depth - 1)),
            right: Some(make_tree(depth - 1)),
        })
    }
}

pub fn check_tree(node: &Node) -> u64 {
    match (&node.left, &node.right) {
        (Some(l), Some(r)) => 1 + check_tree(l) + check_tree(r),
        _ => 1,
    }
}

pub fn run_binary_trees(requested: u32) -> (u32, u64, Vec<(u64, u32, u64)>, u32, u64) {
    let min_depth: u32 = 4;
    let effective_max = requested.max(min_depth + 2);
    let stretch_depth = effective_max + 1;

    let stretch_check = {
        let stretch = make_tree(stretch_depth);
        check_tree(&stretch)
    };

    let long_lived = make_tree(effective_max);

    let mut depth_results = Vec::new();
    let mut depth = min_depth;
    while depth <= effective_max {
        let iterations: u64 = 1u64 << (effective_max - depth + min_depth);
        let mut total: u64 = 0;
        for _ in 0..iterations {
            let tree = make_tree(depth);
            total += check_tree(&tree);
        }
        depth_results.push((iterations, depth, total));
        depth += 2;
    }

    let long_lived_check = check_tree(&long_lived);
    (
        stretch_depth,
        stretch_check,
        depth_results,
        effective_max,
        long_lived_check,
    )
}
