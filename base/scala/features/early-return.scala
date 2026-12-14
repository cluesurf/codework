def firstEven(nums: List[Int]): Int =
  val iterator = nums.iterator
  while iterator.hasNext do
    val value = iterator.next()
    if value % 2 == 0 then return value
  -1

@main def run(): Unit =
  println(firstEven(List(1, 3, 8, 10)))
  println(firstEven(List(1, 3, 5)))
