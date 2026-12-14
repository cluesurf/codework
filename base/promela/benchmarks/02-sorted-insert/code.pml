inline is_sorted(arr, length, ok) {
  byte idx_s = 0;
  ok = true;
  do
  :: idx_s + 1 < length ->
       if
       :: arr[idx_s] > arr[idx_s + 1] -> ok = false
       :: else -> skip
       fi;
       idx_s = idx_s + 1
  :: else -> break
  od
}

inline count_of(arr, length, target, total) {
  byte idx_c = 0;
  total = 0;
  do
  :: idx_c < length ->
       if
       :: arr[idx_c] == target -> total = total + 1
       :: else -> skip
       fi;
       idx_c = idx_c + 1
  :: else -> break
  od
}

inline sorted_insert(arr, length, key) {
  byte pos = length;
  do
  :: pos > 0 && arr[pos - 1] > key ->
       arr[pos] = arr[pos - 1];
       pos = pos - 1
  :: else -> break
  od;
  arr[pos] = key;
  length = length + 1
}
