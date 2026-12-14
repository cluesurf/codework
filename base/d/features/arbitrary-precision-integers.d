import std.bigint : BigInt;
import std.stdio : writeln;

BigInt factorial(int n) {
    BigInt result = 1;
    for (int i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}

void main() {
    writeln(BigInt(2) ^^ 100);
    writeln(factorial(30));
}
