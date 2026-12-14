/*@ requires -10000 <= unit_price <= 10000;
  @ requires -10000 <= quantity <= 10000;
  @ assigns \nothing;
  @ ensures \result == unit_price * quantity;
  @*/
int line_total(int unit_price, int quantity) {
  return unit_price * quantity;
}
