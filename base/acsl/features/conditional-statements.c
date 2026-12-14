/*@ requires \valid(log);
  @ assigns *log;
  @ behavior pos:  assumes n > 0;  ensures *log == "pos";
  @ behavior zero: assumes n == 0; ensures *log == "zero";
  @ behavior neg:  assumes n < 0;  ensures *log == "neg";
  @ complete behaviors;
  @ disjoint behaviors;
  @*/
void record_sign(int n, const char **log) {
  if (n > 0) {
    *log = "pos";
  } else if (n == 0) {
    *log = "zero";
  } else {
    *log = "neg";
  }
}
