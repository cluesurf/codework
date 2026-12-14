let base = 10
let next = base + 5

// Plain `let` bindings cannot be reassigned; explicit mutation uses `ref`.
let count = ref(0)
count := count.contents + 1
count := count.contents + 1

assert(base == 10)
assert(next == 15)
assert(count.contents == 2)
Console.log((base, next, count.contents))
