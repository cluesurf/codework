#[derive(PartialEq, Eq)]
struct Node {
    label: &'static str,
    items: Vec<i32>,
}

#[kani::proof]
fn verify_structural_equality() {
    let first = Node { label: "a", items: vec![1, 2] };
    let second = Node { label: "a", items: vec![1, 2] };
    let third = Node { label: "a", items: vec![1, 3] };

    assert!(first == second);
    assert!(first != third);
}
