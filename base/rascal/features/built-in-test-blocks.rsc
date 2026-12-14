module BuiltInTests

int add(int a, int b) = a + b;

test bool addTwoAndThree() = add(2, 3) == 5;
