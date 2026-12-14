errordomain GeometryError {
    INVALID_DIMENSION
}

class Rectangle : Object {
    public int width;
    public int height;
    public int area;

    public Rectangle (int width, int height) throws GeometryError {
        if (width <= 0 || height <= 0) {
            throw new GeometryError.INVALID_DIMENSION ("dimensions must be positive");
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
    }
}

void main () {
    try {
        var rectangle = new Rectangle (3, 6);
        print ("%d x %d = %d\n", rectangle.width, rectangle.height, rectangle.area);
        var invalid = new Rectangle (-1, 4);
        print ("%d\n", invalid.area);
    } catch (GeometryError error) {
        print ("error: %s\n", error.message);
    }
}
