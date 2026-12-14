public class ParallelLoops {
    public static def parallelSquare(xs: Rail[Long]): Rail[Long] {
        val ys = new Rail[Long](xs.size);
        if (xs.size > 0) {
            finish for (i in 0..(xs.size - 1)) async {
                ys(i) = xs(i) * xs(i);
            }
        }
        return ys;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(parallelSquare([1, 2, 3, 4, 5, 6]));
        Console.OUT.println(parallelSquare(new Rail[Long](0)));
    }
}
