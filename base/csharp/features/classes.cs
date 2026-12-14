using System;

var alice = new BankAccount("Alice", 100m);
var bob = new BankAccount("Bob", 20m);

Console.WriteLine(alice.Deposit(50m));
Console.WriteLine(bob.Balance);

sealed class BankAccount(string owner, decimal balance)
{
    public string Owner { get; } = owner;
    public decimal Balance { get; private set; } = balance;

    public decimal Deposit(decimal amount)
    {
        Balance += amount;
        return Balance;
    }
}
