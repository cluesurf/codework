#import "Basic";

base :: 10;

add_base :: (x: int) -> int {
    return x + base;
}

call_with_local_base :: () -> int {
    base := 100;
    return add_base(5);
}

main :: () {
    print("%\n", call_with_local_base());
}
