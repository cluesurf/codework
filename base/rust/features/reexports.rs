mod math_internal {
    pub fn clamp(x: i32, lo: i32, hi: i32) -> i32 {
        x.max(lo).min(hi)
    }
}

mod prelude {
    pub use crate::math_internal::clamp;
}

use prelude::clamp;

fn main() {
    println!("{} {}", clamp(15, 0, 10), clamp(-2, 0, 10));
}
