import std.env;
import std.fmt;
import code;

fn main(): i32 {
    const args: List<string> = std.env.args();
    var requested: i64 = 14;
    if args.len() > 1 {
        const parsed: ?i64 = std.fmt.parse_i64(args[1]);
        if parsed != none {
            requested = parsed!;
        }
    }

    const min_depth: i64 = 4;
    const effective_max: i64 = if requested < min_depth + 2 { min_depth + 2 } else { requested };
    const stretch_depth: i64 = effective_max + 1;

    const stretch_tree: ^code.TreeNode = code.make_tree(stretch_depth);
    print_string(std.fmt.format("stretch tree of depth {}\t check: {}", stretch_depth, code.check_tree(stretch_tree)));
    print_newline();

    const long_lived_tree: ^code.TreeNode = code.make_tree(effective_max);

    var depth: i64 = min_depth;
    while depth <= effective_max {
        const iterations: i64 = 1 << (effective_max - depth + min_depth);
        const total: i64 = code.check_depth(depth, iterations);
        print_string(std.fmt.format("{}\t trees of depth {}\t check: {}", iterations, depth, total));
        print_newline();
        depth = depth + 2;
    }

    print_string(std.fmt.format("long lived tree of depth {}\t check: {}", effective_max, code.check_tree(long_lived_tree)));
    print_newline();
    return 0;
}
