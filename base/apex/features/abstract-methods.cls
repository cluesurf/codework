public class ShapeDemo {
    public abstract class Shape {
        public abstract Double area();
        public String summary() {
            return 'area=' + area();
        }
    }

    public class Rectangle extends Shape {
        private Double width;
        private Double height;
        public Rectangle(Double w, Double h) { width = w; height = h; }
        public override Double area() { return width * height; }
    }
}
