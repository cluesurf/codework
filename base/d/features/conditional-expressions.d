import std.stdio : writeln;

string classify(int temperature) {
    immutable string tier = temperature >= 30 ? "hot" : (temperature >= 15 ? "mild" : "cold");
    return tier;
}

void main() {
    writeln(classify(32), " ", classify(20), " ", classify(5));
}
