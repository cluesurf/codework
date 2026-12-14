public class Rectangle {
    public Decimal width;
    public Decimal height;
    public Decimal area;

    public Rectangle(Decimal width, Decimal height) {
        if (width <= 0 || height <= 0) {
            throw new IllegalArgumentException('Dimensions must be positive');
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
    }
}
