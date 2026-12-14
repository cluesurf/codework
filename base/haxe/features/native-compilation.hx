// Compile to a standalone native binary: haxe -main Main --cpp bin
// Execute directly with: ./bin/Main
class Main {
    public static function main():Void {
        #if sys
        Sys.println("Hello, Ada!");
        #else
        trace("Hello, Ada!");
        #end
    }
}
