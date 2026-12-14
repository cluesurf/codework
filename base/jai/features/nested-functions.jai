#import "Basic";
#import "Math";

hypotenuse :: (width: float64, height: float64) -> float64 {
    square :: (value: float64) -> float64 {
        return value * value;
    }
    return sqrt(square(width) + square(height));
}

main :: () {
    print("% %\n", hypotenuse(3.0, 4.0), hypotenuse(5.0, 12.0));
}
