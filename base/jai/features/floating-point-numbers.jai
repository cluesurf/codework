#import "Basic";

circle_area :: (radius: float64) -> float64 {
    return 3.141592653589793 * radius * radius;
}

main :: () {
    zero: float64 = 0.0;
    positive_infinity := 1.0 / zero;
    not_a_number      := zero / zero;
    is_infinity := positive_infinity > 0.0 && positive_infinity == positive_infinity + 1.0;
    is_nan      := not_a_number != not_a_number;
    print("area=% inf=% (%) nan=%\n", circle_area(2.5), positive_infinity, is_infinity, is_nan);
}
