primitive Search
  fun first_even(nums: Array[I64] box): I64 =>
    for n in nums.values() do
      if (n % 2) == 0 then
        return n
      end
    end
    -1

actor Main
  new create(env: Env) =>
    env.out.print(Search.first_even([as I64: 1; 3; 8; 10]).string()) // 8
    env.out.print(Search.first_even([as I64: 1; 3; 5]).string())     // -1
