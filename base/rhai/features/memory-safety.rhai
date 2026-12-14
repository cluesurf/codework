// Rhai values use Rust ownership with value semantics and no tracing GC.
let numbers = [10, 20, 30, 40];
let slice = numbers.extract(0, 3);

let total = 0;
for n in slice {
    total += n;
}

numbers.push(50);
print(`sum=${total}, len=${numbers.len()}`); // sum=60, len=5
