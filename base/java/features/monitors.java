public class Monitors {
    static class BoundedSlot {
        private Integer value;
        synchronized void put(int item) throws InterruptedException {
            while (value != null) wait();
            value = item;
            notifyAll();
        }
        synchronized int take() throws InterruptedException {
            while (value == null) wait();
            int item = value;
            value = null;
            notifyAll();
            return item;
        }
    }
    public static void main(String[] args) throws InterruptedException {
        BoundedSlot slot = new BoundedSlot();
        Thread producer = new Thread(() -> { try { slot.put(99); } catch (InterruptedException ignored) {} });
        producer.start();
        System.out.println(slot.take());
        producer.join();
    }
}
