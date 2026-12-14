using System;

namespace Demo;

class BankAccount
{
    public StringView Owner;
    public int Balance;

    public this(StringView owner, int balance)
    {
        Owner = owner;
        Balance = balance;
    }

    public int Deposit(int amount)
    {
        Balance += amount;
        return Balance;
    }
}

class Program
{
    public static void Main()
    {
        let alice = scope BankAccount("Alice", 100);
        let bob = scope BankAccount("Bob", 20);

        Console.WriteLine(alice.Deposit(50)); // 150
        Console.WriteLine(bob.Balance);       // 20
    }
}
