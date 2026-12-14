package demo {
    public class Counter {
        public static function main():void {
            var counter:int = 5;
            var before:int = counter++;
            var after:int = ++counter;
            trace(before, after, counter); // 5 7 7
        }
    }
}
