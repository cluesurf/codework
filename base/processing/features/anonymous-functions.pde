import java.util.function.IntUnaryOperator;

IntUnaryOperator makeAdder(int step) {
  return x -> x + step;
}

void setup() {
  IntUnaryOperator addFive = makeAdder(5);
  println(addFive.applyAsInt(7));
  exit();
}
