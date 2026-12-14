exception IndexOutOfBounds(int)

let readAt = (nums: array<int>, index: int): int =>
  switch nums->Array.get(index) {
  | Some(value) => value
  | None => throw(IndexOutOfBounds(index))
  }

let nums = [10, 20, 30]
let valid = readAt(nums, 2)
let outOfBoundsCaught = try {
  let _ = readAt(nums, 5)
  false
} catch {
| IndexOutOfBounds(_) => true
}

assert(valid == 30)
assert(outOfBoundsCaught == true)
Console.log((valid, outOfBoundsCaught))
