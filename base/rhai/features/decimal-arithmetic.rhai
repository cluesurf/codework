// Requires Rhai's `decimal` feature backed by rust_decimal.
let sum = parse_decimal("0.1") + parse_decimal("0.2");
let total = parse_decimal("19.99") * parse_decimal("3");

print(sum == parse_decimal("0.3")); // true
print(total);                       // 59.97
