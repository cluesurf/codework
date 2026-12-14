proc readAt(nums: [] int, index: int): int {
  // Chapel checks array bounds by default (disabled only under --fast).
  return nums[index];
}

const nums = [10, 20, 30];
assert(readAt(nums, 2) == 30);
writeln(readAt(nums, 2));

// Out-of-bounds indexing halts at runtime with an index-out-of-bounds error:
// readAt(nums, 5);
