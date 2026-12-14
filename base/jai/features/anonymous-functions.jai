#import "Basic";

Int_Transform :: #type (int) -> int;

// Jai anonymous procedures do not implicitly capture stack frames,
// so compile-time $step specializes the returned procedure.
make_adder :: ($step: int) -> Int_Transform {
    return (value: int) -> int {
        return value + step;
    };
}

main :: () {
    add_five := make_adder(5);
    print("% %\n", add_five(7), make_adder(10)(3));
}
