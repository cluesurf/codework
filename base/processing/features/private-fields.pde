class SecretCounter {
  private int count = 0;

  int next() {
    count++;
    return count;
  }
}

void setup() {
  SecretCounter counter = new SecretCounter();
  println(counter.next() + " " + counter.next());
  exit();
}
