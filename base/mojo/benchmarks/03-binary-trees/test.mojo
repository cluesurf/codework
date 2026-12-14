from std.sys import argv
from code import make_tree, check_tree, free_tree, run_depth


fn main() raises:
    var args = argv()
    var min_depth = 4
    var requested = 14
    if len(args) > 1:
        requested = atol(args[1])

    var effective_max = requested
    if effective_max < min_depth + 2:
        effective_max = min_depth + 2
    var stretch_depth = effective_max + 1

    var stretch = make_tree(stretch_depth)
    print(
        "stretch tree of depth "
        + String(stretch_depth)
        + "\t check: "
        + String(check_tree(stretch))
    )
    free_tree(stretch)

    var long_lived = make_tree(effective_max)

    var depth = min_depth
    while depth <= effective_max:
        var iterations = 1 << (effective_max - depth + min_depth)
        var total = run_depth(depth, iterations)
        print(
            String(iterations)
            + "\t trees of depth "
            + String(depth)
            + "\t check: "
            + String(total)
        )
        depth += 2

    print(
        "long lived tree of depth "
        + String(effective_max)
        + "\t check: "
        + String(check_tree(long_lived))
    )
    free_tree(long_lived)
