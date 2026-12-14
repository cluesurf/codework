package demo {
    public class DynamicSlot {
        public static function main():void {
            var slot:* = 10;
            var sum:int = slot + 5;
            slot = "ten";
            var length:int = slot.length;
            trace(sum, length); // 15 3
        }
    }
}
