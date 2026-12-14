class Main {
    static function parseOrDefault(text:String, fallback:Int):Int {
        return try {
            final parsed = Std.parseInt(text);
            if (parsed == null) {
                throw new haxe.Exception('Invalid integer: $text');
            }
            parsed;
        } catch (_:haxe.Exception) {
            fallback;
        };
    }

    static function main() {
        trace(parseOrDefault("42", 0));
        trace(parseOrDefault("bad", 0));
    }
}
