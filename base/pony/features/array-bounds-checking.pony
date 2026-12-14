primitive SafeIndex
  fun read_at(nums: Array[I64] box, index: USize): I64 ? =>
    nums(index)?

actor Main
  new create(env: Env) =>
    let nums = [as I64: 10; 20; 30]
    let valid: String = try SafeIndex.read_at(nums, 2)?.string() else "out_of_bounds" end
    let invalid: String = try SafeIndex.read_at(nums, 5)?.string() else "out_of_bounds" end
    env.out.print(valid)   // 30
    env.out.print(invalid) // out_of_bounds
