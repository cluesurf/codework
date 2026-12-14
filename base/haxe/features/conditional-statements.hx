class Main {
    static function recordSign(n:Int, log:Array<String>):Void {
        if (n > 0) {
            log.push("pos");
        } else if (n == 0) {
            log.push("zero");
        } else {
            log.push("neg");
        }
    }

    static function main() {
        final log:Array<String> = [];
        recordSign(4, log);
        recordSign(0, log);
        recordSign(-9, log);
        trace(log);
    }
}
