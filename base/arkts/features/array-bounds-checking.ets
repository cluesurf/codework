export function readAt(nums: number[], index: number): number {
  // ArkTS static arrays enforce bounds at runtime and throw an out-of-bounds error.
  return nums[index];
}

const nums: number[] = [10, 20, 30];
console.log(readAt(nums, 2));

try {
  console.log(readAt(nums, 5));
} catch (error) {
  console.log((error as Error).name);
}
