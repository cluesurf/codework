package demo {
    public class Search {
        public static function firstEven(nums:Array):int {
            for each (var n:int in nums) {
                if (n % 2 == 0) {
                    return n;
                }
            }
            return -1;
        }
    }
}
