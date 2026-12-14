struct Node {
    value: i32,
}

fn buildTokens() -> i32 {
    // Inline data-stack bump arena freed in O(1) at scope exit.
    var arena: Node[>..] = [];
    let first .= arena.push(Node { 10 });
    let second .= arena.push(Node { 20 });
    let third .= arena.push(Node { 12 });
    return first.value + second.value + third.value;
}

fn main() {
    print(buildTokens()); // 42
}
