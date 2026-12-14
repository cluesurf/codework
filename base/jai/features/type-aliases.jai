#import "Basic";
#import "Math";

Point2D :: [2] float64;

manhattan :: (point: Point2D) -> float64 {
    return abs(point[0]) + abs(point[1]);
}

main :: () {
    raw_pair := float64.[3.0, 4.0];
    print("%\n", manhattan(raw_pair));
}
