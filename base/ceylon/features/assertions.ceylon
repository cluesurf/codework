Integer positiveRatio(Integer numerator, Integer denominator) {
    assert (denominator > 0);
    return numerator / denominator;
}

shared void run() {
    print(positiveRatio(10, 2));
    try {
        print(positiveRatio(10, 0));
    } catch (AssertionError error) {
        print("assertion failed");
    }
}
