fn halvings(n) {
    let steps = 0;
    while n > 1 {
        n /= 2;
        steps += 1;
    }
    steps
}

print(halvings(1));  // 0
print(halvings(16)); // 4
