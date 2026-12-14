public class FloatDemo {
    public static Double circleArea(Double radius) {
        return 3.141592653589793 * radius * radius;
    }

    public static String inspectSpecials() {
        Double area = circleArea(2.5);
        try {
            Double inf = 1.0 / 0.0; // Apex traps divide-by-zero with MathException
            return String.valueOf(inf);
        } catch (MathException ex) {
            return 'area=' + area + ', divByZero=' + ex.getMessage();
        }
    }
}
