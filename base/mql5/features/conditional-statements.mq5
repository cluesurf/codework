void RecordSign(int n, string &log[]) {
   int idx = ArraySize(log);
   ArrayResize(log, idx + 1);
   if (n > 0) {
      log[idx] = "pos";
   } else if (n == 0) {
      log[idx] = "zero";
   } else {
      log[idx] = "neg";
   }
}

void OnStart() {
   string log[];
   RecordSign(5, log);
   RecordSign(0, log);
   RecordSign(-2, log);
   Print(log[0], ",", log[1], ",", log[2]);
}
