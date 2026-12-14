mod math_internal {
    pub fn clamp(value: i32, low: i32, high: i32) -> i32 {
        if value < low {
            low
        } else if value > high {
            high
        } else {
            value
        }
    }
}

mod prelude {
    pub use super::math_internal::clamp;
}

use prelude::clamp;

fn main() {
    assert_eq!(clamp(15, 0, 10), 10);
    assert_eq!(clamp(-2, 0, 10), 0);
}
