// Compile this single Haxe source to multiple ecosystems:
// haxe -main Main --js out/main.js
// haxe -main Main --cpp out/cpp
class Main {
    public static function greet(name:String):String {
        return 'Hello, $name!';
    }

    static function main() {
        trace(greet("Ada"));
    }
}
