#[derive(Drop, Debug, PartialEq)]
struct Node {
    label: ByteArray,
    values: Array<u32>,
}

fn main() {
    let first = Node { label: "a", values: array![1_u32, 2] };
    let second = Node { label: "a", values: array![1_u32, 2] };
    let different = Node { label: "a", values: array![1_u32, 3] };

    assert_eq!(first == second, true);
    assert_eq!(first == different, false);
}
