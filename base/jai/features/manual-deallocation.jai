#import "Basic";

main :: () {
    count :: 4;
    ptr := cast(*int) alloc(count * size_of(int));
    ptr[0] = 5;
    ptr[1] = 10;
    ptr[2] = 15;
    ptr[3] = 20;

    total := 0;
    for i: 0..count - 1 total += ptr[i];

    free(ptr);
    ptr = null;
    print("sum=% cleared=%\n", total, ptr == null);
}
