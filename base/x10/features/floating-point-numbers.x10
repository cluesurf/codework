public class FloatingPointNumbers {
    public static def circleArea(radius: Double): Double {
        return 3.141592653589793 * radius * radius;
    }

    public static def main(args: Rail[String]) {
        val area = circleArea(2.5);
        val inf = 1.0 / 0.0;
        val nan = 0.0 / 0.0;

        Console.OUT.println("area=" + area);
        Console.OUT.println("inf=" + inf + " isNaN=" + nan.isNaN() + " nanNeq=" + (nan != nan));
    }
}
