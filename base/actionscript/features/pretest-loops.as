package demo {
    public class Halve {
        public static function halvings(n:int):int {
            var steps:int = 0;
            while (n > 1) {
                n = int(n / 2);
                steps++;
            }
            return steps;
        }
    }
}
