// Under `#![deny(unused_variables)]`, leaving `let extra = width + height;`
// unread fails compilation until consumed or explicitly discarded with `_`.
fn compute_area(width: i32, height: i32) -> i32 {
    let _extra = width + height;
    width * height
}

fn main() {
    assert_eq!(compute_area(6, 7), 42);
}
