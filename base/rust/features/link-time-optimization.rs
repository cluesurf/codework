// Enable whole-program LTO in Cargo.toml (`lto = "fat"`) or:
// rustc -O -C lto=fat link-time-optimization.rs -o app
mod math_unit {
    pub fn double_val(x: i32) -> i32 {
        x * 2
    }
}

fn main() {
    println!("{}", math_unit::double_val(21));
}
