// Compile to portable HashLink bytecode: haxe -main Main --hl hello.hl
// Run on the HashLink VM: hl hello.hl (or --jvm hello.jar with java -jar hello.jar)
class Main {
    public static function main():Void {
        #if sys
        Sys.println("Hello, Ada!");
        #else
        trace("Hello, Ada!");
        #end
    }
}
