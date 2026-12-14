fn parsePositive(text) {
    let value = parse_int(text);
    if value <= 0 {
        throw `expected positive integer, got ${value}`;
    }
    value
}

fn parseOrZero(text) {
    try {
        parsePositive(text)
    } catch (err) {
        0
    }
}

print(parseOrZero("-4")); // 0
print(parseOrZero("12")); // 12
