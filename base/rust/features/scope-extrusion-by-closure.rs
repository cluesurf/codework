fn make_adder(offset: i32) -> impl Fn(i32) -> i32 {
    move |value| value + offset
}

fn main() {
    let add_seven = make_adder(7);
    let add_ten = make_adder(10);
    assert_eq!(add_seven(5), 12);
    assert_eq!(add_ten(5), 15);
    println!("{} {}", add_seven(5), add_ten(5));
}
