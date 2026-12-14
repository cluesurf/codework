// CLI harness for 03-binary-trees in Goose.
import os;
import code;

fn parse_i32(text: u8[:]) -> i32 {
    var value: i32 = 0;
    for i in 0..text.len {
        let ch = text[i];
        if ch >= 48 && ch <= 57 {
            value = value * 10 + ((ch - 48) as i32);
        }
    }
    return value;
}

fn main() {
    let cli_args = args();
    let min_depth: i32 = 4;
    let requested: i32 = if cli_args.len > 1 { parse_i32(cli_args[1]) } else { 14 };
    let effective_max: i32 = if requested < min_depth + 2 { min_depth + 2 } else { requested };
    let stretch_depth: i32 = effective_max + 1;

    let stretch_check = build_and_check(stretch_depth);
    print("stretch tree of depth ", stretch_depth, "\t check: ", stretch_check);

    var long_lived_nodes: TreeNode[>..] = [];
    let long_lived_top = build_node(long_lived_nodes, effective_max);

    var depth: i32 = min_depth;
    while depth <= effective_max {
        let iterations: i64 = 1 << ((effective_max - depth + min_depth) as u32);
        var total: i64 = 0;
        for _ in 0..iterations {
            total = total + build_and_check(depth);
        }
        print(iterations, "\t trees of depth ", depth, "\t check: ", total);
        depth = depth + 2;
    }

    let long_check = check_node(long_lived_nodes, long_lived_top);
    print("long lived tree of depth ", effective_max, "\t check: ", long_check);
}
