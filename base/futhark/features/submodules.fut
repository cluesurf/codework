module math = {
  def square (x: i64) : i64 =
    x * x

  module test = {
    def check_square : bool =
      assert (square 5 == 25) (square (-4) == 16)
  }
}

entry main : (i64, bool) =
  (math.square 5, math.test.check_square)
