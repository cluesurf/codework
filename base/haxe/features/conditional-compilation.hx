class Main {
    static function platformSep():String {
        #if windows
        return "\\";
        #else
        return "/";
        #end
    }

    static function main() {
        trace(platformSep());
    }
}
