struct Node {
    value: i32,
    next: i32,
}

fn regionSum() -> i32 {
    var region: Node[>..] = [];
    let first .= region.push(Node { 14, 1 });
    let second .= region.push(Node { 28, -1 });
    // Returning first out of this scope is rejected statically by region rules.
    return first.value + second.value;
}

fn main() {
    print(regionSum()); // 42
}
