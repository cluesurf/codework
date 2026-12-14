using Main;

class Main {
    public static function shout(text:String):String {
        return text.toUpperCase() + "!";
    }

    static function main() {
        trace("hello".shout());
    }
}
