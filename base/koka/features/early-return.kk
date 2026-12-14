pub fun first-even(nums : list<int>) : int
  nums.foreach fn(n)
    if n % 2 == 0 then return n
  -1

pub fun main()
  println(first-even([1, 3, 8, 10]))
  println(first-even([1, 3, 5]))
