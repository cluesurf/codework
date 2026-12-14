class BankAccount
{
  U8 *owner;
  I64 balance;
};

I64 Deposit(BankAccount *acc, I64 amount)
{
  acc->balance += amount;
  return acc->balance;
}

BankAccount alice = {"Alice", 100};
BankAccount bob   = {"Bob", 100};
Deposit(&alice, 50);
"%s=%d %s=%d\n", alice.owner, alice.balance, bob.owner, bob.balance;
