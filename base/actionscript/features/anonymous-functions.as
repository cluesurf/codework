package demo {
    public class Closures {
        public static function makeAdder(step:int):Function {
            return function(value:int):int {
                return value + step;
            };
        }

        public static function main():void {
            var addFive:Function = makeAdder(5);
            trace(addFive(7)); // 12
        }
    }
}
