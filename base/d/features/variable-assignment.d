import std.stdio : writeln;

int trackScore() {
    int score = 10;
    score = score + 15;
    score = 40;
    return score;
}

void main() {
    writeln(trackScore());
}
