#import "Basic";

main :: () {
    small:   s8  = 127;
    port:    u16 = 65535;
    counter: s64 = 1_000_000_000_000;
    print("s8=% (% bytes)\n", small, size_of(s8));
    print("u16=% (% bytes)\n", port, size_of(u16));
    print("s64=% (% bytes)\n", counter, size_of(s64));
}
