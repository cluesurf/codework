shared void run() {
    Boolean isReady = true;
    Boolean hasError = false;
    Boolean canProceed = isReady && !hasError;
    Boolean blocked = !isReady || hasError;
    Boolean falseComparison = false || (3 > 5);
    Boolean isBoolean = true is Boolean;
    // Boolean invalid = 1; // Compile-time type error: Integer is not Boolean
    print("proceed=``canProceed`` blocked=``blocked`` comparison=``falseComparison`` isBoolean=``isBoolean``");
}
