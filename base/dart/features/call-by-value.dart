int addTenLocally(int amount) {
  amount = amount + 10;
  return amount;
}

void main() {
  var price = 50;
  final updated = addTenLocally(price);
  print('returned=$updated price=$price');
}
