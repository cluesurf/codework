import std.stdio : writeln;

int lookupUpdatedScore(string name) {
    int[string] scores = [
        "ada": 95,
        "lin": 88,
        "sam": 91,
    ];
    scores["lin"] = 92;
    return scores[name];
}

void main() {
    writeln(lookupUpdatedScore("lin"), " ", lookupUpdatedScore("ada"));
}
