public class ImplicitReceiver {
    static class Counter {
        int value;

        Counter(int start) {
            this.value = start;
        }

        void add(int delta) {
            value += delta;
        }

        int applyUpdates() {
            add(5);
            add(3);
            return value;
        }
    }

    public static void main(String[] args) {
        System.out.println(new Counter(10).applyUpdates());
    }
}
