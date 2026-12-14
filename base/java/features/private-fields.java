public class PrivateFields {
    static class SecretCounter {
        private int count = 0;

        public int next() {
            return ++count;
        }
    }

    public static void main(String[] args) {
        SecretCounter counter = new SecretCounter();
        // Direct access `counter.count` outside SecretCounter fails compilation.
        System.out.println(counter.next() + " " + counter.next());
    }
}
