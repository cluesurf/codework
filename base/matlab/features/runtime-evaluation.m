% eval parses and executes a dynamically constructed MATLAB expression string
expression = "6 * 7";
answer = eval(expression);
second = eval("10 + 5 * 2");

assert(answer == 42);
assert(second == 20);
