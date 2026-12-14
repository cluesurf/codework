functions {
  int record_sign(int n) {
    int sign_code = 0;
    if (n > 0) {
      print("pos");
      sign_code = 1;
    } else if (n == 0) {
      print("zero");
      sign_code = 0;
    } else {
      print("neg");
      sign_code = -1;
    }
    return sign_code;
  }
}

transformed data {
  int first = record_sign(4);   // pos
  int second = record_sign(0);  // zero
  int third = record_sign(-9);  // neg
}
