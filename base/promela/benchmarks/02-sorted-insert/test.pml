#include "code.pml"

inline check_insert(arr, length, key) {
  byte before_len = length;
  byte v = 0;
  byte before_counts[7];
  byte after_count = 0;
  bool ok = false;

  do
  :: v <= 6 ->
       count_of(arr, before_len, v, before_counts[v]);
       v = v + 1
  :: else -> break
  od;

  sorted_insert(arr, length, key);
  assert(length == before_len + 1);

  is_sorted(arr, length, ok);
  assert(ok);

  v = 0;
  do
  :: v <= 6 ->
       count_of(arr, length, v, after_count);
       if
       :: v == key -> assert(after_count == before_counts[v] + 1)
       :: else -> assert(after_count == before_counts[v])
       fi;
       v = v + 1
  :: else -> break
  od
}

init {
  byte items[8];
  byte len = 0;

  check_insert(items, len, 3);
  check_insert(items, len, 1);
  check_insert(items, len, 5);
  check_insert(items, len, 2);
  check_insert(items, len, 2);
  check_insert(items, len, 0);
  check_insert(items, len, 6)
}
