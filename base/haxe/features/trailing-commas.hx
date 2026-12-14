class Main {
    static function joinTwo(
        first:String,
        second:String,
    ):String {
        return first + "-" + second;
    }

    static function main() {
        final colors = [
            "red",
            "green",
            "blue",
        ];
        trace(colors.length);
        trace(joinTwo("red", "blue",));
    }
}
