fn main() {
    let isReady: bool = true;
    let hasError: bool = false;
    let canProceed = isReady && !hasError;
    let blocked = !isReady || hasError;
    // if 1 { } // compile error: condition requires bool, not integer
    print(canProceed, " ", blocked); // true false
}
