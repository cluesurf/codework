def main(): Unit \ IO =
    let isReady: Bool = true;
    let hasError: Bool = false;
    println(isReady and not hasError);
    println(not isReady or hasError);
    println(false or (3 > 5))
    // Using an integer like `if (1) ...` fails compilation: Flix requires Bool.
