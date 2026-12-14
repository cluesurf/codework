class Main {
    static function lookupPort(service:String):Null<Int> {
        final ports = [
            "http" => 80,
            "https" => 443,
            "ssh" => 22,
        ];
        return ports[service];
    }

    static function main() {
        trace(lookupPort("https"));
        trace(lookupPort("ssh"));
    }
}
