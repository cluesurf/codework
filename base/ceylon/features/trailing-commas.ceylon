[String+] colors = [
    "red",
    "green",
    "blue",
];

String joinTwo(
    String first,
    String second,
) => "``first``-``second``";

shared void run() {
    print(colors.size);
    print(joinTwo(
        "red",
        "blue",
    ));
}
