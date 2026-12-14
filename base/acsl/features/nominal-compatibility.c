typedef struct { int id; } Account;
typedef struct { int id; } Customer;
/*@ requires \valid(account);
  @ assigns account->id;
  @ ensures account->id == 0;
  @*/
void close_account(Account *account) {
  account->id = 0;
}
