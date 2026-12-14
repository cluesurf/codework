pub mod stats {
    pub fn minimum(first: i32, second: i32) -> i32 {
        if first < second { first } else { second }
    }
    pub fn maximum(first: i32, second: i32) -> i32 {
        if first > second { first } else { second }
    }
    pub fn absolute(value: i32) -> i32 {
        value.abs()
    }
}

use stats::{maximum, minimum};

fn main() {
    assert_eq!(minimum(3, 7), 3);
    assert_eq!(maximum(3, 7), 7);
    // Calling `absolute(-3)` unqualified fails to compile: not imported into scope.
    println!("{} {}", minimum(3, 7), maximum(3, 7));
}
