import std.math;
import std.stdio : writeln;

void main() {
    // `^^` is right-associative and binds tighter than unary `-`.
    writeln(2 ^^ 3 ^^ 2);
    writeln(3 ^^ 4);
    writeln(-2 ^^ 2);
}
