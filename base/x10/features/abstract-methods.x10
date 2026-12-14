public class AbstractMethods {
    abstract static class Shape {
        public abstract def area(): Double;

        public def summary(): String {
            return "area=" + area();
        }
    }

    static class Rectangle extends Shape {
        val width: Double;
        val height: Double;

        public def this(width: Double, height: Double) {
            this.width = width;
            this.height = height;
        }

        public def area(): Double {
            return width * height;
        }
    }

    public static def main(args: Rail[String]) {
        // new Shape(); // compile error: cannot instantiate abstract class
        val rect: Shape = new Rectangle(4.0, 5.0);
        Console.OUT.println(rect.summary());
    }
}
