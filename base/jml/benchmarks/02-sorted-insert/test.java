class Test {
  /*@ requires items != null && items.length < 1000;
    @ requires (\forall int i; 0 <= i && i + 1 < items.length; items[i] <= items[i + 1]);
    @ ensures \result == true;
    @*/
  static boolean verifyInsert(int[] items, int key) {
    int[] inserted = Code.insertSorted(items, key);
    //@ assert inserted.length == items.length + 1;
    //@ assert (\forall int i; 0 <= i && i + 1 < inserted.length; inserted[i] <= inserted[i + 1]);
    return Code.isSorted(inserted) && inserted.length == items.length + 1;
  }

  public static void main(String[] arguments) {
    int[] empty = new int[0];
    int[] sample = new int[] { 1, 3, 5 };
    int[] dupes = new int[] { 1, 2, 2, 4 };

    //@ assert verifyInsert(empty, 2);
    //@ assert verifyInsert(sample, 0);
    //@ assert verifyInsert(sample, 3);
    //@ assert verifyInsert(sample, 6);
    //@ assert verifyInsert(dupes, 2);
  }
}
