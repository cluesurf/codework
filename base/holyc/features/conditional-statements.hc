U0 RecordSign(I64 n, U8 *log)
{
  if (n > 0) {
    StrCat(log, "pos");
  } else if (n == 0) {
    StrCat(log, "zero");
  } else {
    StrCat(log, "neg");
  }
}

U8 log[32] = "";
RecordSign(-5, log);
"%s\n", log;
