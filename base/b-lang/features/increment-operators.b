main() {
  extrn printf;
  auto counter, before, after;
  counter = 5;
  before = counter++;
  after = ++counter;
  /* before = 5, after = 7, counter = 7 */
  printf("%d %d %d*n", before, after, counter);
}
