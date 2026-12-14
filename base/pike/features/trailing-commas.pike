// Pike allows trailing commas in container literals and enums (not parameter lists).
string join_two(string first, string second) {
    return first + "-" + second;
}

int main() {
    array(string) colors = ({
        "red",
        "green",
        "blue",
    });
    write("%d %s\n", sizeof(colors), join_two("red", "blue"));
    return 0;
}
