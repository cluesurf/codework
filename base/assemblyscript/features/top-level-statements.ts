// Top-level statements compile directly into the WebAssembly module start function.
const factorLeft: i32 = 6;
const factorRight: i32 = 7;
const total: i32 = factorLeft * factorRight;
assert(total == 42);
console.log(total.toString());
