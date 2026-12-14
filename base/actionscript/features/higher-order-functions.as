package demo {
    public class Combinators {
        public static function applyTwice(fn:Function, value:int):int {
            return fn(fn(value));
        }

        public static function main():void {
            var result:int = applyTwice(function(x:int):int { return x + 3; }, 4);
            trace(result); // 10
        }
    }
}
