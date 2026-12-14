def oddSquareSum(nums: List[Int]): Int =
  nums.iterator
    .filter(_ % 2 != 0)
    .map(n => n * n)
    .sum

@main def run(): Unit =
  println(oddSquareSum(List(1, 2, 3, 4, 5)))
