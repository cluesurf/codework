// Division by zero produces a first-class ErrorKind.Div0 value that flows
// cleanly through surrounding arithmetic instead of throwing an exception
computeWithDivisor(divisor: Number): Number =
    (10 / divisor) + 5;

validResult = computeWithDivisor(5);                 // 7
propagatedError = computeWithDivisor(0);             // ErrorKind.Div0 (#DIV/0!)
isDivZeroError = IsError(propagatedError);           // true
recoveredValue = IfError(computeWithDivisor(0), -1); // -1
