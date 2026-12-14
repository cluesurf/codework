def evenSumPairs(xs: List[Int32], ys: List[Int32]): List[(Int32, Int32)] =
    forM (
        x <- xs;
        y <- ys;
        pair <- if (Int32.modulo(x + y, 2) == 0) (x, y) :: Nil else Nil
    ) yield pair

def main(): Unit \ IO =
    println(evenSumPairs(List#{1, 2, 3}, List#{10, 20}))
