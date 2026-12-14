// Run directly via Goose's bundled TinyCC JIT: goose sum_step.goose
fn sum_step(n: i64) -> i64 {
    var total: i64 = 0;
    for i: i64 in 1..(n + 1) {
        total = total + i;
    }
    return total;
}

fn main() {
    print(sum_step(100000)); // 5000050000
}
