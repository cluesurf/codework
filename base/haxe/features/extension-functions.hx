using Main;

class Main {
    public static function words(text:String):Array<String> {
        return text.split(" ");
    }

    static function main() {
        final parts = "alpha beta gamma".words();
        trace(parts);
        trace(parts.length);
    }
}
