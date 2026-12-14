class SecretCounter {
    private int count;

    fun int next() {
        count++;
        return count;
    }
}

SecretCounter counter;
<<< counter.next(), counter.next() >>>; // 1 2
// Direct external access like counter.count is rejected by encapsulation
