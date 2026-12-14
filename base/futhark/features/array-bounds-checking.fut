-- Every array index is bounds-checked at runtime unless wrapped in `#[unsafe]`.
def read_at [n] (nums: [n]i64) (index: i64) : i64 =
  nums[index]

entry main : i64 =
  let nums = [10i64, 20i64, 30i64]
  -- Calling `read_at nums 5` aborts with a runtime index-out-of-bounds error.
  in read_at nums 2
