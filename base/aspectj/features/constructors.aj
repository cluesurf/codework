public class Rectangle {
    final int width;
    final int height;
    final int area;

    public Rectangle(int width, int height) {
        if (width <= 0 || height <= 0) {
            throw new IllegalArgumentException("Dimensions must be positive");
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
    }
}
