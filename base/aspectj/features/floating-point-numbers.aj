public class FloatingPointNumbers {
    public static double circleArea(double radius) {
        return 3.141592653589793 * radius * radius;
    }

    public static void main(String[] args) {
        double area = circleArea(2.5);
        double inf = 1.0 / 0.0;
        double nan = 0.0 / 0.0;
        System.out.println(area + ", " + Double.isInfinite(inf) + ", " + (nan != nan));
    }
}
