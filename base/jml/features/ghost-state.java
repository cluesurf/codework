class GhostState {
    static final class BoundedStack {
        private final int[] items = new int[16];
        /*@ spec_public @*/ private int top = 0;
        //@ public ghost int[] history = new int[16];

        //@ requires top < items.length;
        //@ assignable items[top], top, history[top];
        //@ ensures top == \old(top) + 1 && history[top - 1] == value;
        void push(int value) {
            items[top] = value;
            //@ set history[top] = value;
            top++;
        }

        //@ requires top > 0;
        //@ ensures \result == history[top - 1];
        //@ pure
        int peek() { return items[top - 1]; }
    }

    public static void main(String[] args) {
        BoundedStack stack = new BoundedStack();
        stack.push(10);
        System.out.println(stack.peek());
    }
}
