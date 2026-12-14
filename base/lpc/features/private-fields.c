// Blueprint object: /obj/secret_counter.c
private int count = 0;

public int next() {
  count += 1;
  return count;
}

// External objects can call counter->next() (1, then 2),
// while direct access to count outside this object is rejected.
