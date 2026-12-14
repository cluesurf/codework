#[derive(PartialEq, Eq)]
struct Node {
    label: String,
    items: Vec<i32>,
}

fn main() {
    let left = Node { label: String::from("a"), items: vec![1, 2] };
    let right = Node { label: String::from("a"), items: vec![1, 2] };
    let other = Node { label: String::from("a"), items: vec![1, 3] };
    assert!(left == right);
    assert!(left != other);
}
