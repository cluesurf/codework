#import "Basic";

main :: () {
    million := 1_000_000;
    equal := million == 1000000;
    assert(equal);
    print("% == 1000000 -> %\n", million, equal);
}
