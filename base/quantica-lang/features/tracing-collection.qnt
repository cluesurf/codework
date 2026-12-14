struct Node {
    value: string,
    next: Option<Node>,
}

fn spawn_orphan_cycle() {
    let mut orphan_a = Node { value: "orphanA", next: None };
    let mut orphan_b = Node { value: "orphanB", next: Some(orphan_a) };
    orphan_a.next = Some(orphan_b);
}

fn main() {
    let tail = Node { value: "tail", next: None };
    let middle = Node { value: "middle", next: Some(tail) };
    let head = Node { value: "head", next: Some(middle) };

    spawn_orphan_cycle();
    gc_collect();

    // head -> middle -> tail stays reachable while orphan_a <-> orphan_b is reclaimed.
    print(head.next.unwrap().next.unwrap().value);
}
