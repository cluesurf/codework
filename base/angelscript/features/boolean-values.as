void main() {
    bool isReady = true;
    bool hasError = false;
    bool canProceed = isReady && !hasError;
    bool blocked = !isReady || hasError;
    // bool invalid = 1; // compile-time error: int is not implicitly convertible to bool
    print(canProceed + " " + blocked + "\n");
}
