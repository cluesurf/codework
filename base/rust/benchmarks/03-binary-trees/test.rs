mod code;

use std::env;

fn main() {
    let requested: u32 = env::args()
        .nth(1)
        .and_then(|s| s.parse().ok())
        .unwrap_or(14);

    let (stretch_depth, stretch_check, depth_results, effective_max, long_lived_check) =
        code::run_binary_trees(requested);

    println!(
        "stretch tree of depth {}\t check: {}",
        stretch_depth, stretch_check
    );
    for (iterations, depth, total) in depth_results {
        println!("{}\t trees of depth {}\t check: {}", iterations, depth, total);
    }
    println!(
        "long lived tree of depth {}\t check: {}",
        effective_max, long_lived_check
    );
}
