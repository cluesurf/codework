public class BoundedSlot {
    private Integer value;
    public synchronized void put(int item) throws InterruptedException {
        while (value != null) wait();
        value = item;
        notifyAll();
    }
    public synchronized int take() throws InterruptedException {
        while (value == null) wait();
        int result = value;
        value = null;
        notifyAll();
        return result;
    }
    public static int transfer() throws InterruptedException {
        BoundedSlot slot = new BoundedSlot();
        Thread p = new Thread(() -> { try { slot.put(99); } catch (InterruptedException ignored) {} });
        p.start();
        int received = slot.take();
        p.join();
        return received;
    }
}
