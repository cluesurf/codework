#import "Basic";

record_sign :: (n: int, log: *[..] string) {
    if n > 0 {
        array_add(log, "pos");
    } else if n == 0 {
        array_add(log, "zero");
    } else {
        array_add(log, "neg");
    }
}

main :: () {
    log: [..] string;
    defer array_free(log);
    record_sign(4, *log);
    record_sign(0, *log);
    record_sign(-9, *log);
    print("%\n", log);
}
