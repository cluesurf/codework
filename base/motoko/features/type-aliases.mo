import Float "mo:base/Float";

type Point2D = (Float, Float);

func manhattan(point : Point2D) : Float {
  Float.abs(point.0) + Float.abs(point.1)
};

let rawTuple : (Float, Float) = (3.0, 4.0);
assert (manhattan(rawTuple) == 7.0);
