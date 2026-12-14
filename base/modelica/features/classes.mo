class BankAccount
  parameter String owner;
  discrete Real balance(start = 100.0);

  function deposit
    input Real current;
    input Real amount;
    output Real updated = current + amount;
  end deposit;
end BankAccount;

model BankDemo
  BankAccount alice(owner = "Alice");
  BankAccount bob(owner = "Bob");
algorithm
  when initial() then
    alice.balance := BankAccount.deposit(alice.balance, 50.0);
  end when;
end BankDemo;
