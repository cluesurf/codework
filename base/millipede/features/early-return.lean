mp def firstEven (nums : Array Int64) : Int64 := do
  for n in nums do
    if n % 2 == 0 then
      return n
  return -1

#eval firstEven #[3, 7, 4, 9, 6] -- 4
