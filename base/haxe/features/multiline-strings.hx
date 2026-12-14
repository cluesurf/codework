class Main {
    static function main() {
        final address = "Line 1
Line 2";
        final lines = address.split("\n");
        trace(lines.length);
        trace(lines[0] + " / " + lines[1]);
    }
}
