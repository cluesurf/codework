package demo {
    public class Shifts {
        public static function main():void {
            var left:int = 3 << 2;          // 12
            var arithRight:int = -16 >> 2;  // -4
            var logicRight:uint = -16 >>> 2; // 1073741820
            trace(left, arithRight, logicRight);
        }
    }
}
