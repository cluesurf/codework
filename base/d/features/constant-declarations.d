import std.stdio : writeln;

enum int MAX_RETRIES = 3;

int totalAttempts(int extra) {
    return MAX_RETRIES + extra;
}

void main() {
    writeln(totalAttempts(2));
}
