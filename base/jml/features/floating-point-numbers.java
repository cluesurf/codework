class FloatingPointNumbers {
    //@ requires radius >= 0.0;
    //@ pure
    static double circleArea(double radius) {
        return 3.141592653589793 * radius * radius;
    }

    public static void main(String[] args) {
        double area = circleArea(2.5);
        double infinity = 1.0 / 0.0;
        double notANumber = 0.0 / 0.0;
        System.out.println(area + " " + infinity + " " + Double.isNaN(notANumber));
    }
}
