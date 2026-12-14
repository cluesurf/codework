#[derive(PartialEq, Eq)]
struct Node {
    label: String,
    children: Vec<i32>,
}

fn main() {
    let first = Node { label: String::from("a"), children: vec![1, 2] };
    let second = Node { label: String::from("a"), children: vec![1, 2] };
    let third = Node { label: String::from("a"), children: vec![1, 3] };
    assert!(first == second);
    assert!(first != third);
    println!("equal={} different={}", first == second, first == third);
}
