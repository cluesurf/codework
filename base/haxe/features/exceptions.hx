class Main {
    static function parsePositive(text:String):Int {
        final parsed = Std.parseInt(text);
        if (parsed == null || parsed <= 0) {
            throw new haxe.Exception('Expected positive integer, got: $text');
        }
        return parsed;
    }

    static function safePositive(text:String):Int {
        return try {
            parsePositive(text);
        } catch (_:haxe.Exception) {
            0;
        };
    }

    static function main() {
        trace(safePositive("12"));
        trace(safePositive("-4"));
    }
}
