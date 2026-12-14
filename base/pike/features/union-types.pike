#pragma strict_types

string format_id(int|string identifier) {
    if (intp(identifier)) {
        return "#" + (string)identifier;
    }
    return "@" + identifier;
}

int main() {
    write("%s %s\n", format_id(42), format_id("ada"));
    return 0;
}
