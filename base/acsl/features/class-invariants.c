typedef struct { int balance; } Account;
/*@ type invariant nonneg_balance(Account a) = a.balance >= 0; */
/*@ requires \valid(a) && n >= 0;
  @ assigns a->balance;
  @ ensures a->balance == \old(a->balance) + n;
  @*/
void deposit(Account *a, int n) {
  a->balance += n;
}
/*@ requires \valid(a) && 0 <= n <= a->balance;
  @ assigns a->balance;
  @ ensures a->balance == \old(a->balance) - n;
  @*/
void withdraw(Account *a, int n) {
  a->balance -= n;
}
