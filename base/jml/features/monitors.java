class Monitors {
    static final class BoundedSlot {
        /*@ spec_public @*/ private boolean filled = false;
        private int slot = 0;

        synchronized void put(int value) throws InterruptedException {
            while (filled) { wait(); }
            slot = value;
            filled = true;
            notifyAll();
        }

        synchronized int take() throws InterruptedException {
            while (!filled) { wait(); }
            int result = slot;
            filled = false;
            notifyAll();
            return result;
        }
    }

    public static void main(String[] args) throws InterruptedException {
        BoundedSlot monitor = new BoundedSlot();
        Thread producer = new Thread(() -> {
            try { monitor.put(99); } catch (InterruptedException ignored) { }
        });
        producer.start();
        System.out.println(monitor.take());
        producer.join();
    }
}
