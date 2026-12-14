fn main() {
    let data = [10, 20, 30, 40, 50];
    let middle: &[i32] = &data[1..4];
    let sum: i32 = middle.iter().sum();
    let same_addr = std::ptr::eq(&middle[0], &data[1]);
    println!("sum={sum} zero_copy={same_addr}");
}
