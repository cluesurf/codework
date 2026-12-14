addTenLocally(amount) {
  amount = amount + 10;
  return(amount);
}

main() {
  extrn printf;
  auto price, result;
  price = 50;
  result = addTenLocally(price);
  /* Prints 60 and 50: price is unchanged */
  printf("%d %d*n", result, price);
}
