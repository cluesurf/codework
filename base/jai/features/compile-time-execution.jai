#import "Basic";

factorial :: (n: int) -> int {
    result := 1;
    for 2..n result *= it;
    return result;
}

FACT_6 :: #run factorial(6);

main :: () {
    print("%\n", FACT_6);
}
