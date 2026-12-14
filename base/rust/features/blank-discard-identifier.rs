fn second_value<A, B>(pair: (A, B)) -> B {
    let (_, second) = pair;
    second
}

fn main() {
    println!("{} {}", second_value((10, 42)), second_value(("skip", "keep")));
}
