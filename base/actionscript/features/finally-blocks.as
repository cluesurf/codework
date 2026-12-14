package demo {
    public class Cleanup {
        public static function runWithCleanup(shouldFail:Boolean, log:Array):void {
            try {
                log.push("open");
                if (shouldFail) {
                    throw new Error("boom");
                }
            } finally {
                log.push("closed");
            }
        }
    }
}
