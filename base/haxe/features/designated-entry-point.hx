class Main {
    public static function main():Void {
        #if sys
        Sys.println("ready");
        Sys.exit(0);
        #else
        trace("ready");
        #end
    }
}
