init {
  int counter = 5;
  int before;
  int after;
  before = counter;
  counter++;
  counter++;
  after = counter;
  assert(before == 5 && after == 7 && counter == 7)
}
