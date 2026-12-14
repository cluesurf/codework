primitive DivisorSearch
  fun find_divisor(nums: Array[I64] box, d: I64): String =>
    for n in nums.values() do
      if (n % d) == 0 then
        break "found:" + n.string()
      end
      "none"
    else
      "none"
    end

actor Main
  new create(env: Env) =>
    env.out.print(DivisorSearch.find_divisor([as I64: 3; 6; 7], 2)) // found:6
    env.out.print(DivisorSearch.find_divisor([as I64: 3; 5; 7], 2)) // none
    env.out.print(DivisorSearch.find_divisor(Array[I64], 2))        // none
