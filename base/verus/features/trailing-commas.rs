use vstd::prelude::*;

verus! {

pub fn color_count() -> (count: usize)
    ensures
        count == 3,
{
    let colors = [
        "red",
        "green",
        "blue",
    ];
    colors.len()
}

} // verus!

pub fn join_two(
    first: &str,
    second: &str,
) -> String {
    format!("{first}-{second}")
}

fn main() {
    assert_eq!(color_count(), 3);
    assert_eq!(join_two("red", "blue",), "red-blue");
}
