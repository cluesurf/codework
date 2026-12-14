class Main {
    static function formatTag(prefix:String, text:String):String {
        return prefix + text;
    }

    static function main() {
        final infoLog = formatTag.bind("[info] ");
        trace(infoLog("ready"));
    }
}
