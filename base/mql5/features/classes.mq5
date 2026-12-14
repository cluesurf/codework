class BankAccount {
public:
   string owner;
   double balance;
   BankAccount(string name, double initial) : owner(name), balance(initial) {}
   double Deposit(double amount) {
      balance += amount;
      return balance;
   }
};

void OnStart() {
   BankAccount ada("Ada", 100.0);
   BankAccount bob("Bob", 100.0);
   ada.Deposit(50.0);
   Print(ada.balance, " / ", bob.balance);
}
