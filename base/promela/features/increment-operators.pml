init {
  int counter = 5;
  int before = counter;
  counter++;
  counter++;
  int after = counter;
  assert(before == 5 && after == 7 && counter == 7);
}
