contract SignClassifier {
  state {
    last_sign: string;
  }

  entry record_sign(n: i64)
    writes(last_sign)
  {
    if n > 0 {
      last_sign = "pos";
    } else if n == 0 {
      last_sign = "zero";
    } else {
      last_sign = "neg";
    }
    emit SignRecorded(last_sign);
  }

  event SignRecorded(label: string);
}
