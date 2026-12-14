fn main() {
    let items = [10, 20, 30, 40, 50];
    let middle: &[i32] = &items[1..4];
    let sum: i32 = middle.iter().sum();
    println!("{sum}");
}
