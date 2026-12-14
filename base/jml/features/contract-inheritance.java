class ContractInheritance {
    static class Queue {
        /*@ spec_public @*/ int size = 0;

        //@ requires x > 0;
        //@ assignable size;
        //@ ensures size == \old(size) + 1;
        void push(int x) { size++; }
    }

    static class ZeroQueue extends Queue {
        /*@ spec_public @*/ int lastValue = 0;

        //@ also requires x >= 0;
        //@ assignable size, lastValue;
        //@ ensures size == \old(size) + 1 && lastValue == x;
        @Override
        void push(int x) {
            lastValue = x;
            if (x > 0) { super.push(x); } else { size++; }
        }
    }

    public static void main(String[] args) {
        ZeroQueue queue = new ZeroQueue();
        queue.push(0);
        queue.push(5);
        System.out.println(queue.size + " last=" + queue.lastValue);
    }
}
