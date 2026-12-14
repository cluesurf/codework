// Leaving `let extra = width + height;` unread triggers Cairo's
// `unused-variable` compiler diagnostic until consumed or prefixed with `_`.
fn compute_area(width: u32, height: u32) -> u32 {
    let _extra = width + height;
    width * height
}

fn main() {
    assert_eq!(compute_area(6, 7), 42);
}
