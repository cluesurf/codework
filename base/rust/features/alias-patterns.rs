fn inspect(pair: (i32, i32)) -> (i32, (i32, i32)) {
    match pair {
        whole @ (x, y) => (x + y, whole),
    }
}

fn main() {
    println!("{:?} {:?}", inspect((3, 7)), inspect((0, 5)));
}
