package demo {
    public class Pricing {
        public static function lineTotal(unitPrice:int, quantity:int):int {
            return unitPrice * quantity;
        }

        public static function main():void {
            var total:int = lineTotal(15, 3);
            trace(total); // 45
            // lineTotal("15", 3); // strict-mode compile error
        }
    }
}
