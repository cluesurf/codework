fn read_unchecked(items: &[i32; 3], index: usize) -> i32 {
    unsafe { *items.get_unchecked(index) }
}

fn main() {
    let items = [10, 20, 30];
    // Calling `items.get_unchecked(2)` outside `unsafe` is rejected at compile time.
    println!("{}", read_unchecked(&items, 2));
}
