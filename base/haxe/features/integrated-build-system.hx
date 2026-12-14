// Native Haxe build configuration (build.hxml):
// -cp src
// -main GreetCli
// --cpp bin/greet-cli
// Build cleanly with: haxe build.hxml
class GreetCli {
    public static function main():Void {
        #if sys
        Sys.println("Hello, Ada!");
        #else
        trace("Hello, Ada!");
        #end
    }
}
