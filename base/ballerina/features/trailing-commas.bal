import ballerina/io;

// Ballerina requires clean separator commas in lists and parameter lists,
// while record type fields terminate each line uniformly with semicolons.
type Palette record {|
    string primary;
    string accent;
|};

function joinTwo(
    string first,
    string second
) returns string {
    return first + "-" + second;
}

public function main() {
    string[] colors = [
        "red",
        "green",
        "blue"
    ];
    Palette palette = {primary: colors[0], accent: colors[2]};
    io:println(colors.length());
    io:println(joinTwo(palette.primary, palette.accent));
}
