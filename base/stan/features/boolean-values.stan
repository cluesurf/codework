transformed data {
  // Stan represents truth values as int (1 for true, 0 for false).
  int is_ready = 1;
  int has_error = 0;
  int can_proceed = is_ready && !has_error; // 1
  int blocked = !is_ready || has_error;     // 0
  int comparison = 0 || (3 > 5);            // 0
}
