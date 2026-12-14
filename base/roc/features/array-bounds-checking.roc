module [read_at]

# `List.get` always checks bounds and returns `Err(OutOfBounds)` on invalid indices.
read_at : List I64, U64 -> Result I64 [OutOfBounds]
read_at = |nums, index|
    List.get(nums, index)

expect read_at([10, 20, 30], 2) == Ok(30)
expect read_at([10, 20, 30], 5) == Err(OutOfBounds)
