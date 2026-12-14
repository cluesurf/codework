package demo {
    public class Floats {
        public static function circleArea(radius:Number):Number {
            return 3.141592653589793 * radius * radius;
        }

        public static function main():void {
            var area:Number = circleArea(2.5);
            var inf:Number = 1.0 / 0.0;
            var nan:Number = 0.0 / 0.0;
            trace(area, inf, nan != nan); // 19.634954084936208 Infinity true
        }
    }
}
