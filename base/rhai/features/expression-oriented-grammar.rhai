fn parityLabel(n) {
    const label = if n % 2 == 0 {
        "even"
    } else {
        "odd"
    };
    label
}

print(parityLabel(8)); // even
print(parityLabel(5)); // odd
