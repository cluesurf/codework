#import "Basic";

stringify_value :: (value: $T) -> int {
    #if T == string {
        return value.count;
    } else {
        return value + 1;
    }
}

main :: () {
    print("% %\n", stringify_value("hello"), stringify_value(10));
}
