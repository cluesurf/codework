export function find_divisor(nums: readonly number[], d: number): string {
  for (const value of nums) {
    if (value % d === 0) {
      return `found:${value}`
    }
  }
  return 'none'
}

// TSRX template loops include a built-in @empty completion clause.
export function DivisorList({ nums, d }: { nums: number[]; d: number }) @{
  const matches = nums.filter((value) => value % d === 0)
  <>
    <ul>
      @for (const match of matches; key match) {
        <li>{'found:' + match}</li>
      } @empty {
        <li>none</li>
      }
    </ul>
  </>
}

console.log(find_divisor([3, 6, 7], 2))
console.log(find_divisor([3, 5, 7], 2))
console.log(find_divisor([], 2))
