// Transparent typedef alias is interchangeable with its underlying type
typedef sequence<double> Point2D;

[Exposed=(Window, Worker)]
interface Geometry {
  double manhattan(Point2D p);
};
