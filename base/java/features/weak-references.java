import java.lang.ref.WeakReference;

public class WeakReferences {
    record Node(String label) {}

    public static void main(String[] args) {
        Node strong = new Node("cache");
        WeakReference<Node> weak = new WeakReference<>(strong);
        System.out.println("alive=" + (weak.get() != null));
        strong = null;
        System.gc();
        System.out.println("after_gc=" + weak.get());
    }
}
