#import "Basic";

Celsius    :: #type,distinct float64;
Fahrenheit :: #type,distinct float64;

is_boiling :: (temperature: Celsius) -> bool {
    return cast(float64) temperature >= 100.0;
}

main :: () {
    boiling := cast(Celsius) 100.0;
    warm    := cast(Fahrenheit) 100.0;
    print("boiling=% warm=%\n", is_boiling(boiling), warm);
    // is_boiling(warm) and is_boiling(100.0) are compile-time type errors.
}
