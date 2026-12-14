int outerTotal = 0;
int innerTotal = 0;

init {
  c_code {
    int total = 10;
    {
      int total = 25;
      now.innerTotal = total;
    }
    now.outerTotal = total;
  };
  assert(innerTotal == 25 && outerTotal == 10)
}
