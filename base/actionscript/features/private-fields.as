package demo {
    public class SecretCounter {
        private var count:int = 0;

        public function next():int {
            count++;
            return count;
        }
    }
}
