int parallelSum() throws InterruptedException {
  final int[] partials = new int[2];
  Thread first = new Thread(() -> { partials[0] = 1 + 2 + 3; });
  Thread second = new Thread(() -> { partials[1] = 4 + 5 + 6; });
  first.start();
  second.start();
  first.join();
  second.join();
  return partials[0] + partials[1];
}
