class Main {
    static function matches(input:String):Bool {
        final semver = ~/^\d+\.\d+\.\d+$/;
        return semver.match(input);
    }

    static function main() {
        trace(matches("1.4.2"));
        trace(matches("v1.4"));
    }
}
