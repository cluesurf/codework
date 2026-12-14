init {
  int leftShift = 3 << 2;
  int arithRight = -16 >> 2;
  int logicalRight = 0;
  c_code {
    Pinit->logicalRight = (int)(((unsigned int)-16) >> 2);
  };
  assert(leftShift == 12 && arithRight == -4 && logicalRight == 1073741820);
}
