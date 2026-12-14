public class AbstractMethods {
    static abstract class Shape {
        abstract double area();
        String summary() {
            return "area=" + area();
        }
    }

    static class Rectangle extends Shape {
        final double width, height;
        Rectangle(double width, double height) {
            this.width = width;
            this.height = height;
        }
        @Override
        double area() { return width * height; }
    }

    public static String run() {
        return new Rectangle(4.0, 5.0).summary(); // "area=20.0"
    }
}
