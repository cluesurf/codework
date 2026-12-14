class Code {
  /*@ public normal_behavior
    @   requires items != null;
    @   ensures \result == (\forall int i; 0 <= i && i + 1 < items.length; items[i] <= items[i + 1]);
    @   pure
    @*/
  static boolean isSorted(int[] items) {
    //@ loop_invariant 0 <= idx && idx <= items.length;
    //@ loop_invariant (\forall int j; 0 <= j && j + 1 < idx && j + 1 < items.length; items[j] <= items[j + 1]);
    //@ decreases items.length - idx;
    for (int idx = 0; idx + 1 < items.length; idx++) {
      if (items[idx] > items[idx + 1]) {
        return false;
      }
    }
    return true;
  }

  /*@ public normal_behavior
    @   requires items != null;
    @   requires items.length < 1000;
    @   requires (\forall int i; 0 <= i && i + 1 < items.length; items[i] <= items[i + 1]);
    @   ensures \result != null;
    @   ensures \result.length == items.length + 1;
    @   ensures (\forall int i; 0 <= i && i + 1 < \result.length; \result[i] <= \result[i + 1]);
    @   ensures (\exists int p; 0 <= p && p <= items.length;
    @     \result[p] == key &&
    @     (\forall int i; 0 <= i && i < p; \result[i] == items[i]) &&
    @     (\forall int i; p <= i && i < items.length; \result[i + 1] == items[i]));
    @*/
  static int[] insertSorted(int[] items, int key) {
    int n = items.length;
    int pos = 0;

    //@ loop_invariant 0 <= pos && pos <= n;
    //@ loop_invariant (\forall int i; 0 <= i && i < pos; items[i] < key);
    //@ decreases n - pos;
    while (pos < n && items[pos] < key) {
      pos++;
    }

    int[] result = new int[n + 1];

    //@ loop_invariant 0 <= i && i <= pos;
    //@ loop_invariant (\forall int j; 0 <= j && j < i; result[j] == items[j]);
    //@ decreases pos - i;
    for (int i = 0; i < pos; i++) {
      result[i] = items[i];
    }

    result[pos] = key;

    //@ loop_invariant pos <= i && i <= n;
    //@ loop_invariant (\forall int j; 0 <= j && j < pos; result[j] == items[j]);
    //@ loop_invariant result[pos] == key;
    //@ loop_invariant (\forall int j; pos <= j && j < i; result[j + 1] == items[j]);
    //@ decreases n - i;
    for (int i = pos; i < n; i++) {
      result[i + 1] = items[i];
    }

    return result;
  }
}
