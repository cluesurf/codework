fn middle<A, B, C>(triple: (A, B, C)) -> B {
    let (_, y, _) = triple;
    y
}

fn main() {
    println!("{} {}", middle((1, 42, 9)), middle(("a", "b", "c")));
}
