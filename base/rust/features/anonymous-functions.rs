fn make_adder(step: i32) -> impl Fn(i32) -> i32 {
    move |value| value + step
}

fn main() {
    let add_five = make_adder(5);
    println!("{}", add_five(7));
}
