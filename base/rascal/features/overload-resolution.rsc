module Overloading

str describe(int n) = "int: <n>";
str describe(str s) = "text: <s>";
str describe(int first, int second) = "pair: <first + second>";

list[str] demoDescribe() {
    return [describe(7), describe("ok"), describe(3, 4)];
}
