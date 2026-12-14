def readAt(nums: Array[Int], index: Int): Int =
  nums(index)

@main def run(): Unit =
  val nums = Array(10, 20, 30)
  println(readAt(nums, 2))
  try println(readAt(nums, 5))
  catch case error: ArrayIndexOutOfBoundsException => println(error.getMessage)
