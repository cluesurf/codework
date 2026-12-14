module [cow_update]

# Assigning `copy = original` shares the backing buffer with zero allocation.
# `List.set` sees reference count > 1 and clones lazily so `original` is preserved.
cow_update : {} -> (List I64, List I64)
cow_update = |{}|
    original = [10, 20, 30]
    copy = original
    updated = List.set(copy, 0, 99)
    (original, updated)

expect cow_update({}) == ([10, 20, 30], [99, 20, 30])
