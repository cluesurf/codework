-- Futhark GPU backends (cuda, opencl, hip) map inner fixed-size array
-- operations inside an outer `map` onto block-shared local memory with
-- automatic intra-block synchronization.
def reverse_block (block: [4]i64) : [4]i64 =
  tabulate 4 (\tid -> block[3 - tid])

entry reverse_blocks [b] (blocks: [b][4]i64) : [b][4]i64 =
  map reverse_block blocks

entry main : [4]i64 =
  reverse_block [10, 20, 30, 40]
