package demo {
    public class ByValue {
        public static function addTenLocally(amount:int):int {
            amount = amount + 10;
            return amount;
        }

        public static function main():void {
            var price:int = 50;
            var updated:int = addTenLocally(price);
            trace(updated, price); // 60 50
        }
    }
}
