int logicRight = 0;

init {
  int leftShift = 3 << 2;
  int arithRight = (-16) >> 2;
  c_code {
    now.logicRight = (int)(((unsigned int)(-16)) >> 2);
  };
  assert(leftShift == 12 && arithRight == -4 && logicRight == 1073741820)
}
