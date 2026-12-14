#import "Basic";

main :: () {
    count := 10;
    ptr: *int = *count;
    <<ptr = 25;
    print("%\n", count);
}
