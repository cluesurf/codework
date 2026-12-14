abstract class Shape : Object {
    public abstract double area ();

    public string summary () {
        return "area=%.1f".printf (area ());
    }
}

class Rectangle : Shape {
    private double width;
    private double height;

    public Rectangle (double width, double height) {
        this.width = width;
        this.height = height;
    }

    public override double area () {
        return width * height;
    }
}

void main () {
    Shape rectangle = new Rectangle (4.0, 5.0);
    print ("%s\n", rectangle.summary ());
    // var bad = new Shape (); // compile error: cannot instantiate abstract class
}
