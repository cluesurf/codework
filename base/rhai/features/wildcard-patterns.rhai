fn middle(triple) {
    switch triple.len() {
        3 => triple[1],
        _ => (),
    }
}

print(middle([10, 20, 30])); // 20
print(middle([1, 2]));       // ()
