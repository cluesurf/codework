use prusti_contracts::*;

#[requires(index < 3)]
#[ensures(result == items[index])]
fn read_element(items: &[i32; 3], index: usize) -> i32 {
    // Prusti proves `index < 3` statically; unverified out-of-bounds access
    // such as index 5 traps deterministically at runtime.
    items[index]
}

fn main() {
    let items = [10, 20, 30];
    assert_eq!(read_element(&items, 1), 20);
}
