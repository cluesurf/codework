public class Constructors {
    static class Rectangle {
        final int width;
        final int height;
        final int area;

        Rectangle(int width, int height) {
            if (width <= 0 || height <= 0) {
                throw new IllegalArgumentException("dimensions must be positive");
            }
            this.width = width;
            this.height = height;
            this.area = width * height;
        }
    }

    public static void main(String[] args) {
        Rectangle rect = new Rectangle(3, 6);
        System.out.println(rect.width + "x" + rect.height + "=" + rect.area);
    }
}
