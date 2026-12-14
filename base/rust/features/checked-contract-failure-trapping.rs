fn read_element(items: &[i32; 3], index: usize) -> i32 {
    items[index]
}

fn main() {
    let items = [10, 20, 30];
    println!("{}", read_element(&items, 1));
    // read_element(&items, 5) triggers a deterministic bounds-check panic.
}
