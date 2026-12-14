package demo {
    public class SignLog {
        public static function recordSign(n:int, log:Array):void {
            if (n > 0) {
                log.push("pos");
            } else if (n == 0) {
                log.push("zero");
            } else {
                log.push("neg");
            }
        }
    }
}
