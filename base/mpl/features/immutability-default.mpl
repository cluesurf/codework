let base: Int = 10;
let next: Int = base + 5;
// base = 20; // compile error: bindings are immutable by default

let mut counter: Int = 0;
counter = counter + 1;
counter = counter + 1; // 2
