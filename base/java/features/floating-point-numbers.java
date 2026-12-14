public class FloatingPointNumbers {
    static double circleArea(double radius) {
        return 3.141592653589793 * radius * radius;
    }

    public static void main(String[] args) {
        System.out.println(circleArea(2.5));
        System.out.println((1.0 / 0.0) + " " + Double.isNaN(0.0 / 0.0));
    }
}
