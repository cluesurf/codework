// Blueprint object: /obj/bank_account.c
private string owner;
private int balance;

void create(string name, int initial) {
  owner = name;
  balance = initial;
}

int deposit(int amount) {
  balance += amount;
  return balance;
}

int get_balance() { return balance; }
