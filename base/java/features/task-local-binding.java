import java.util.concurrent.CompletableFuture;

public class TaskLocalBinding {
    static final InheritableThreadLocal<String> requestId = new InheritableThreadLocal<>() {
        @Override
        protected String initialValue() {
            return "none";
        }
    };

    public static void main(String[] args) throws Exception {
        CompletableFuture<String> childResult = new CompletableFuture<>();
        CompletableFuture<String> siblingResult = new CompletableFuture<>();
        Thread.startVirtualThread(() -> {
            requestId.set("req-42");
            Thread.startVirtualThread(() -> childResult.complete(requestId.get()));
        });
        Thread.startVirtualThread(() -> siblingResult.complete(requestId.get()));
        System.out.println(childResult.get() + " " + siblingResult.get());
    }
}
