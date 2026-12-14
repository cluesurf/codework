import std.stdio : writeln;

void swapValues(ref int left, ref int right) {
    int saved = left;
    left = right;
    right = saved;
}

void main() {
    int alpha = 10;
    int beta = 25;
    swapValues(alpha, beta);
    writeln(alpha, " ", beta);
}
