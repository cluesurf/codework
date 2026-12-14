// Compiled object exposes symbol `math_sum_v1` independent of Rust name `compute_total`.
#[unsafe(export_name = "math_sum_v1")]
pub extern "C" fn compute_total(a: i32, b: i32) -> i32 {
    a + b
}

fn main() {
    println!("{}", compute_total(11, 9));
}
