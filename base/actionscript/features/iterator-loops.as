package demo {
    public class WordLengths {
        public static function totalLength():int {
            var words:Array = ["ant", "bear", "cat"];
            var total:int = 0;
            for each (var word:String in words) {
                total += word.length;
            }
            return total; // 10
        }
    }
}
