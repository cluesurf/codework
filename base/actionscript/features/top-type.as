package demo {
    public class Universal {
        public static function describeAny(value:*):String {
            if (value is int || value is Number) return "number";
            if (value is String) return "string";
            if (value is Boolean) return "boolean";
            return "other";
        }

        public static function main():void {
            trace(describeAny(42), describeAny("ok"), describeAny(true));
        }
    }
}
