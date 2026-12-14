package demo {
    public class Casts {
        public static function stringLengthOrMinusOne(value:Object):int {
            var text:String = value as String;
            return text != null ? text.length : -1;
        }

        public static function main():void {
            trace(stringLengthOrMinusOne("Ada")); // 3
            trace(stringLengthOrMinusOne(42));    // -1
        }
    }
}
