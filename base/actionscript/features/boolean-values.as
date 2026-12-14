package demo {
    public class Flags {
        public static function main():void {
            var isReady:Boolean = true;
            var hasError:Boolean = false;
            trace(isReady && !hasError); // true
            trace(!isReady || hasError); // false
        }
    }
}
