class AbstractMethods {
    abstract static class Shape {
        //@ ensures \result >= 0.0;
        //@ pure
        abstract double area();

        //@ ensures \result.startsWith("area=");
        //@ pure
        String summary() {
            return "area=" + area();
        }
    }

    static final class Rectangle extends Shape {
        final double width;
        final double height;
        Rectangle(double width, double height) { this.width = width; this.height = height; }

        @Override double area() { return width * height; }
    }

    public static void main(String[] args) {
        Shape rectangle = new Rectangle(4.0, 5.0);
        System.out.println(rectangle.summary());
    }
}
