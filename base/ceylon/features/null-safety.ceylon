String? findCity(String code)
        => if (code == "BKY") then "Berkeley" else null;

String cityOrUnknown(String code)
        => findCity(code) else "unknown";

shared void run() {
    print(cityOrUnknown("BKY"));
    print(cityOrUnknown("ZZZ"));
}
