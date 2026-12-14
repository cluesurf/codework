import java.lang.ref.Cleaner;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

public class ObjectFinalizers {
    private static final Cleaner CLEANER = Cleaner.create();

    static final class ResourceHandle {
        ResourceHandle(List<String> cleanupLog) {
            CLEANER.register(this, () -> cleanupLog.add("released"));
        }
    }

    public static void main(String[] args) throws InterruptedException {
        List<String> cleanupLog = new CopyOnWriteArrayList<>();
        ResourceHandle handle = new ResourceHandle(cleanupLog);
        handle = null;
        for (int attempt = 0; attempt < 50 && cleanupLog.isEmpty(); attempt++) {
            System.gc();
            Thread.sleep(10);
        }
        System.out.println(cleanupLog);
    }
}
