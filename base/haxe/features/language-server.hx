// Haxe Language Server (via `haxe --display`) reports hover signature
// `(name : String) -> String` and go-to-definition for `greet`.
class Main {
    public static function greet(name:String):String {
        return 'Hello, $name!';
    }

    static function main() {
        trace(greet("Ada"));
    }
}
