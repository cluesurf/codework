class Constructors {
    static final class Rectangle {
        /*@ spec_public @*/ final int width;
        /*@ spec_public @*/ final int height;
        /*@ spec_public @*/ final int area;

        //@ public invariant width > 0 && height > 0 && area == width * height;

        //@ requires width > 0 && height > 0;
        //@ ensures this.width == width && this.height == height && this.area == width * height;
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
        Rectangle box = new Rectangle(3, 6);
        System.out.println(box.width + "x" + box.height + "=" + box.area);
    }
}
