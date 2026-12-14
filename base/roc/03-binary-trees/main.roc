app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.Stdout
import pf.OsStr exposing [OsStr]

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

parse_depth : List(OsStr) -> U64
parse_depth = |args| {
    match List.get(args, 0) {
        Ok(arg) =>
            match Str.to_u64(OsStr.display(arg)) {
                Ok(n) => n
                Err(_) => 14
            }
        Err(_) => 14
    }
}

main! : List(OsStr) => Try({}, _)
main! = |args| {
    requested = parse_depth(args)
    min_depth = 4
    max_depth = if requested < min_depth + 2 { min_depth + 2 } else { requested }
    stretch_depth = max_depth + 1

    stretch_tree = make_tree(stretch_depth)
    Stdout.line!("stretch tree of depth ${Num.to_str(stretch_depth)}\t check: ${Num.to_str(check_tree(stretch_tree))}")?

    long_lived_tree = make_tree(max_depth)

    var $depth = min_depth
    while $depth <= max_depth {
        iterations = Num.shift_left_by(1, Num.to_u8(max_depth - $depth + min_depth))
        var $total : U64 = 0
        var $i : U64 = 0
        while $i < iterations {
            tree = make_tree($depth)
            $total = $total + check_tree(tree)
            $i = $i + 1
        }
        Stdout.line!("${Num.to_str(iterations)}\t trees of depth ${Num.to_str($depth)}\t check: ${Num.to_str($total)}")?
        $depth = $depth + 2
    }

    Stdout.line!("long lived tree of depth ${Num.to_str(max_depth)}\t check: ${Num.to_str(check_tree(long_lived_tree))}")
}
