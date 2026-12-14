/*@ assigns \nothing;
  @ ensures \result == amount + 10;
  @*/
int add_ten_locally(int amount) {
  amount = amount + 10;
  return amount;
}
/*@ assigns \nothing;
  @ ensures \result == 60;
  @*/
int inspect_price(void) {
  int price = 50;
  int updated = add_ten_locally(price);
  //@ assert price == 50 && updated == 60;
  return updated;
}
