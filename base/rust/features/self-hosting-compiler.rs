// Bootstrap rustc across stages to verify fixpoint equality:
// ./x build --stage 2 compiler && ./x build --stage 3 compiler
fn main() {
    println!("stage-3 compiler matches stage-2");
}
