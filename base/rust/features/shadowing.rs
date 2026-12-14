fn main() {
    let value = "42";
    let value: i32 = value.parse().unwrap();
    let value = value * 2;
    println!("{value}");
}
