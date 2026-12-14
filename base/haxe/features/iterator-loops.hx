class Main {
    static function totalChars(words:Array<String>):Int {
        var total = 0;
        for (word in words) {
            total += word.length;
        }
        return total;
    }

    static function main() {
        trace(totalChars(["ant", "bear", "cat"]));
        trace(totalChars([]));
    }
}
