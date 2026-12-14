#import "Basic";

main :: () {
    values := int.[10, 20, 30, 40];
    ptr := *values[0];
    third := <<(ptr + 2);
    difference := (ptr + 3) - ptr;
    print("<<(ptr + 2)=% diff=%\n", third, difference);
}
