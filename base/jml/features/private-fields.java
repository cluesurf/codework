class PrivateFields {
    static final class SecretCounter {
        /*@ spec_public @*/ private int count = 0;

        //@ public invariant count >= 0;

        //@ assignable count;
        //@ ensures count == \old(count) + 1 && \result == count;
        public int next() {
            count++;
            return count;
        }
    }

    public static void main(String[] args) {
        SecretCounter counter = new SecretCounter();
        // Direct access to counter.count outside SecretCounter fails encapsulation checks.
        System.out.println(counter.next() + " " + counter.next());
    }
}
