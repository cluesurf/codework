public class ModuleSignatures {
    interface CounterSig<T> {
        T zero();
        T inc(T state);
        int value(T state);
    }

    private static final class CounterImpl implements CounterSig<Integer> {
        public Integer zero() { return 0; }
        public Integer inc(Integer state) { return state + 1; }
        public int value(Integer state) { return state; }
        Integer reset(Integer state) { return 0; }
    }

    static final CounterSig<Integer> COUNTER = new CounterImpl();

    public static void main(String[] args) {
        Integer state = COUNTER.inc(COUNTER.zero());
        System.out.println(COUNTER.value(state));
        // COUNTER.reset(state); // compile error: reset is hidden by CounterSig
    }
}
