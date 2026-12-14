// Incremental query caching is enabled by default in `cargo build`.
// Editing `module_b::compute` invalidates only `module_b` queries while reusing `module_a`.
mod module_a {
    pub fn offset() -> i32 { 10 }
}

mod module_b {
    pub fn compute(x: i32) -> i32 {
        x + super::module_a::offset()
    }
}

fn main() {
    println!("{}", module_b::compute(32));
}
