module [sum_slice, append_after_sum]

# Roc ensures memory safety without a tracing GC via compile-time reference
# counting and strict value semantics, eliminating dangling pointers.
sum_slice : List I64 -> I64
sum_slice = |items|
    List.walk(items, 0, |acc, n| acc + n)

append_after_sum : List I64, I64 -> (I64, U64)
append_after_sum = |items, extra|
    total = sum_slice(items)
    grown = List.append(items, extra)
    (total, List.len(grown))

expect append_after_sum([2, 4, 6], 8) == (12, 4)
