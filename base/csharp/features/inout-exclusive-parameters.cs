using System;
using System.Runtime.CompilerServices;

static void Deposit(ref int accountBalance, int amount) => accountBalance += amount;

static void Transfer(ref int source, ref int target, int amount)
{
    if (Unsafe.AreSame(ref source, ref target))
        throw new InvalidOperationException("Exclusive ref parameters cannot alias");
    source -= amount;
    target += amount;
}

int balance = 100;
Deposit(ref balance, 40);
Console.WriteLine(balance);
try
{
    Transfer(ref balance, ref balance, 10);
}
catch (InvalidOperationException error)
{
    Console.WriteLine(error.Message);
}
