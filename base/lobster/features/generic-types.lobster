// Parameterized generic function preserving static element type T
def first_or_default<T>(items: [T], fallback: T) -> T:
    return if items.length > 0: items[0] else: fallback

let num = first_or_default([10, 20], 0)
let empty: [string] = []
let label = first_or_default(empty, "none")
assert num == 10 and label == "none"
print([string(num), label])
