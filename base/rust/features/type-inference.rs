fn main() {
    let items = [1, 2, 3];
    let doubled: Vec<_> = items.iter().map(|x| x * 2).collect();
    let total: i32 = doubled.iter().sum();
    println!("{total}");
}
