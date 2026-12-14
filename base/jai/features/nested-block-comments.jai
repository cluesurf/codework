#import "Basic";

active_value :: () -> int {
    /*
        Disabled branch kept inside an outer block comment:
        /* disabled := 10 + 20; */
        return 0;
    */
    return 42;
}

main :: () {
    print("%\n", active_value());
}
