import std.complex : abs, complex;
import std.stdio : writeln;

void main() {
    auto first = complex(3.0, 4.0);
    auto second = complex(1.0, -2.0);
    auto sum = first + second;
    auto product = first * second;
    double magnitude = abs(first);
    writeln(sum, " ", product, " ", magnitude);
}
