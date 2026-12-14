// Package manifest (haxelib.json):
// { "name": "hello-demo", "version": "1.0.0", "classPath": "src" }
// Register and build with: haxelib dev hello-demo . && haxe -lib hello-demo -main Main --interp
class Main {
    static function main() {
        trace("hello-demo ready");
    }
}
