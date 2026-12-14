public class AbstractMethods {
    abstract static class Shape {
        abstract double area();

        String summary() {
            return "area=" + area();
        }
    }

    static class Rectangle extends Shape {
        final double width;
        final double height;

        Rectangle(double width, double height) { this.width = width; this.height = height; }
        double area() { return width * height; }
    }

    public static void main(String[] args) {
        // new Shape() is rejected at compile time because Shape is abstract.
        System.out.println(new Rectangle(4.0, 5.0).summary());
    }
}
