use std::env;

struct Node {
    left: Option<Box<Node>>,
    right: Option<Box<Node>>,
}

fn make_tree(depth: u32) -> Box<Node> {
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

fn check_tree(node: &Node) -> u64 {
    match (&node.left, &node.right) {
        (Some(l), Some(r)) => 1 + check_tree(l) + check_tree(r),
        _ => 1,
    }
}

fn main() {
    let min_depth: u32 = 4;
    let requested: u32 = env::args()
        .nth(1)
        .and_then(|s| s.parse().ok())
        .unwrap_or(14);
    let effective_max = requested.max(min_depth + 2);
    let stretch_depth = effective_max + 1;

    {
        let stretch = make_tree(stretch_depth);
        println!(
            "stretch tree of depth {}\t check: {}",
            stretch_depth,
            check_tree(&stretch)
        );
    }

    let long_lived = make_tree(effective_max);

    let mut depth = min_depth;
    while depth <= effective_max {
        let iterations: u64 = 1u64 << (effective_max - depth + min_depth);
        let mut total: u64 = 0;
        for _ in 0..iterations {
            let tree = make_tree(depth);
            total += check_tree(&tree);
        }
        println!("{}\t trees of depth {}\t check: {}", iterations, depth, total);
        depth += 2;
    }

    println!(
        "long lived tree of depth {}\t check: {}",
        effective_max,
        check_tree(&long_lived)
    );
}
