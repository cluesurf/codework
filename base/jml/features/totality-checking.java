class TotalityChecking {
    static final class IntList {
        final int head;
        /*@ nullable @*/ final IntList tail;
        /*@ spec_public @*/ final int size;

        //@ public invariant size >= 1 && (tail != null ==> size == 1 + tail.size);

        IntList(int head, /*@ nullable @*/ IntList tail) {
            this.head = head;
            this.tail = tail;
            this.size = tail == null ? 1 : 1 + tail.size;
        }
    }

    /*@ public normal_behavior
      @   diverges false;
      @   measured_by list == null ? 0 : list.size;
      @   ensures list == null ==> \result == 0;
      @   ensures list != null ==> \result == list.size;
      @   pure
      @*/
    static int length(/*@ nullable @*/ IntList list) {
        return list == null ? 0 : 1 + length(list.tail);
    }

    public static void main(String[] args) {
        IntList xs = new IntList(1, new IntList(2, new IntList(3, null)));
        System.out.println(length(xs));
    }
}
