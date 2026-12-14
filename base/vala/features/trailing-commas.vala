// Vala allows trailing commas in array initializers and enums
// (parameter and argument lists do not take trailing commas).
string join_two (string first, string second) {
    return @"$first-$second";
}

void main () {
    string[] colors = {
        "red",
        "green",
        "blue",
    };

    print ("%d\n", colors.length);
    print ("%s\n", join_two (colors[0], colors[2]));
}
