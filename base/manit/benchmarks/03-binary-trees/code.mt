// 03-binary-trees in ManiT

use std::fmt;

enum Tree {
    Leaf,
    Node(Box<Tree>, Box<Tree>),
}

fn make_tree(depth: int) -> Tree {
    if depth <= 0 {
        return Tree::Leaf;
    }
    return Tree::Node(
        Box::new(make_tree(depth - 1)),
        Box::new(make_tree(depth - 1)),
    );
}

fn check_tree(tree: &Tree) -> int {
    match tree {
        Tree::Leaf => { return 1; }
        Tree::Node(left, right) => {
            return 1 + check_tree(left) + check_tree(right);
        }
    }
}

fn run_binary_trees(requested_depth: int) -> [str] {
    let minimum_depth: int = 4;
    let mut effective_maximum: int = requested_depth;
    if effective_maximum < minimum_depth + 2 {
        effective_maximum = minimum_depth + 2;
    }
    let stretch_depth: int = effective_maximum + 1;

    let mut lines: [str] = [];
    let stretch_tree = make_tree(stretch_depth);
    let stretch_check = check_tree(&stretch_tree);
    lines.push(
        "stretch tree of depth "
        + fmt::int_to_str(stretch_depth)
        + "\t check: "
        + fmt::int_to_str(stretch_check)
    );

    let long_lived_tree = make_tree(effective_maximum);

    let mut depth = minimum_depth;
    while depth <= effective_maximum {
        let iterations: int = 1 << (effective_maximum - depth + minimum_depth);
        let mut total: int = 0;
        let mut step: int = 0;
        while step < iterations {
            let current = make_tree(depth);
            total = total + check_tree(&current);
            step = step + 1;
        }
        lines.push(
            fmt::int_to_str(iterations)
            + "\t trees of depth "
            + fmt::int_to_str(depth)
            + "\t check: "
            + fmt::int_to_str(total)
        );
        depth = depth + 2;
    }

    let long_check = check_tree(&long_lived_tree);
    lines.push(
        "long lived tree of depth "
        + fmt::int_to_str(effective_maximum)
        + "\t check: "
        + fmt::int_to_str(long_check)
    );
    return lines;
}
