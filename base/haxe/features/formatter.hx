// Format deterministically with the official Haxe formatter:
// haxelib run formatter -s src
class Main {
    public static function greet(name:String):String {
        return 'Hello, $name!';
    }

    static function main() {
        trace(greet("Ada"));
    }
}
