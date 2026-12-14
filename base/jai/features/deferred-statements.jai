#import "Basic";

run_with_trace :: (trace: *[..] string) {
    array_add(trace, "open");
    defer array_add(trace, "close");
    array_add(trace, "work");
}

main :: () {
    trace: [..] string;
    defer array_free(trace);
    run_with_trace(*trace);
    print("%\n", trace);
}
