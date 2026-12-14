mtype = { HOT, MILD, COLD };

init {
  int temp = 22;
  mtype tier = (temp >= 30 -> HOT : (temp >= 15 -> MILD : COLD));
  assert(tier == MILD)
}
