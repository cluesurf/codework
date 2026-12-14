// Transpile typed Haxe into readable JavaScript: haxe -main Main --js out/greet.js
// Run the emitted output with: node out/greet.js
class Main {
    public static function greet(name:String):String {
        return 'Hello, $name!';
    }

    static function main() {
        trace(greet("Ada"));
    }
}
