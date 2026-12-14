import x10.util.Pair;

public class TypeAliases {
    public static type Point2D = Pair[Double, Double];

    public static def manhattan(point: Point2D): Double {
        return Math.abs(point.first) + Math.abs(point.second);
    }

    public static def main(args: Rail[String]) {
        val raw = Pair[Double, Double](3.0, 4.0);
        Console.OUT.println(manhattan(raw));
    }
}
