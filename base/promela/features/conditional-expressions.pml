mtype = { hot, mild, cold };

init {
  int temp = 22;
  mtype tier = (temp >= 30 -> hot : (temp >= 15 -> mild : cold));
  assert(tier == mild);
}
