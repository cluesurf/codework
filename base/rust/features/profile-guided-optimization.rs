// Step 1: rustc -C profile-generate=/tmp/pgo -O profile-guided-optimization.rs -o app && ./app
// Step 2: llvm-profdata merge -o merged.profdata /tmp/pgo
// Step 3: rustc -C profile-use=merged.profdata -O profile-guided-optimization.rs -o app
fn classify(x: i32) -> &'static str {
    if x > 0 { "fast" } else { "slow" }
}

fn main() {
    let mut hits = 0;
    for _ in 0..10_000 {
        if classify(1) == "fast" { hits += 1; }
    }
    println!("{} ({hits})", classify(1));
}
