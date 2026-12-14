// Embed at compile time: haxe -main Main -resource version.txt@version --interp
class Main {
    static function embeddedVersionText():String {
        final raw = haxe.Resource.getString("version");
        return raw != null ? StringTools.trim(raw) : "";
    }

    static function main() {
        final version = embeddedVersionText();
        trace(version);
        trace(version.length);
    }
}
