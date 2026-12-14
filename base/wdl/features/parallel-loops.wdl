version 1.1

workflow square_parallel {
  Array[Int] xs = [1, 2, 3, 4, 5, 6]
  scatter (x in xs) {
    Int squared = x * x
  }
  output {
    Array[Int] ys = squared
  }
}
