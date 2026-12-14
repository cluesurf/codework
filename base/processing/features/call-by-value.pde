int addTenLocally(int amount) {
  amount = amount + 10;
  return amount;
}

void setup() {
  int price = 50;
  int result = addTenLocally(price);
  println(result + " " + price);
  exit();
}
