package demo {
    public class Slots {
        public static var callCounter:int = 0;

        public static function getIndex():int {
            callCounter++;
            return 1;
        }

        public static function bumpSlot(counts:Array, indexFn:Function):void {
            counts[indexFn()] += 5;
        }
    }
}
