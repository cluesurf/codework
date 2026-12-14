class Main {
    static function displayName(nickname:Null<String>):String {
        return nickname == null ? "guest" : nickname;
    }

    static function main() {
        var nickname:Null<String> = null;
        trace(displayName(nickname));
        trace(displayName("Ada"));
        trace(displayName(""));
    }
}
