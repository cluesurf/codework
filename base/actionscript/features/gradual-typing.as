package demo {
    public class Boundary {
        public static function loadRaw(flag:Boolean):* {
            return flag ? 21 : "bad";
        }

        public static function doubleCount(n:int):int {
            return n * 2;
        }

        public static function run(flag:Boolean):int {
            var raw:* = loadRaw(flag);
            if (!(raw is int)) {
                throw new TypeError("expected int across boundary");
            }
            return doubleCount(raw);
        }
    }
}
