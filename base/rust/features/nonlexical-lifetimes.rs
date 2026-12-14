fn main() {
    let mut items = vec![10, 20];
    let first = &items[0];
    println!("first={first}");
    items.push(30);
    println!("{items:?}");
}
