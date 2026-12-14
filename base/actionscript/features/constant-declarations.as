package demo {
    public class RetryConfig {
        public static const MAX_RETRIES:int = 3;

        public static function totalAttempts(extra:int):int {
            return MAX_RETRIES + extra;
        }
    }
}
