// Rhai overloads script functions by arity and dispatches types at runtime.
fn describe(value) {
    switch type_of(value) {
        "i64" => `int: ${value}`,
        "string" => `text: ${value}`,
        _ => `other: ${value}`,
    }
}

fn describe(first, second) {
    `pair: ${first + second}`
}

print(describe(7));      // int: 7
print(describe("ok"));   // text: ok
print(describe(3, 4));   // pair: 7
