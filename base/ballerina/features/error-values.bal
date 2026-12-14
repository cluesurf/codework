import ballerina/io;

function safeDivide(int numerator, int divisor) returns int|error {
    if divisor == 0 {
        return error("#DIV/0!");
    }
    return numerator / divisor;
}

function evaluateFormula(int divisor) returns int|error {
    int quotient = check safeDivide(10, divisor);
    return quotient + 5;
}

public function main() {
    io:println(evaluateFormula(5));
    io:println(evaluateFormula(0));
}
