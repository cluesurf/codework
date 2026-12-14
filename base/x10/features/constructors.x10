public class Rectangle {
    public val width: Long;
    public val height: Long;
    public val area: Long;

    public def this(width: Long, height: Long) {
        if (width <= 0 || height <= 0) {
            throw new IllegalArgumentException("dimensions must be positive");
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
    }

    public static def main(args: Rail[String]) {
        val valid = new Rectangle(3, 6);
        Console.OUT.println(valid.width + "x" + valid.height + "=" + valid.area);
        try {
            new Rectangle(-1, 4);
        } catch (err: IllegalArgumentException) {
            Console.OUT.println("rejected: " + err.getMessage());
        }
    }
}
