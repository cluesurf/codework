public class SecretCounter {
    private Integer count = 0;

    public Integer next() {
        count++;
        return count;
    }
}
// External access like counter.count is rejected at compile time
