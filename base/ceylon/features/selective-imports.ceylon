import stats { min, max }

shared void run() {
    print(min(3, 7));
    print(max(3, 7));
    // print(abs(-3)); // Compile-time error: abs is not imported
}
