fn inspect(pair: (i32, i32)) -> (i32, (i32, i32)) {
    match pair {
        whole @ (x, y) => (x + y, whole),
    }
}

fn main() {
    assert_eq!(inspect((3, 7)), (10, (3, 7)));
    assert_eq!(inspect((0, 5)), (5, (0, 5)));
}
