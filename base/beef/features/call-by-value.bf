using System;

namespace Demo;

class Program
{
    static int AddTenLocally(int amount)
    {
        var amount; // shadows immutable value parameter with a local mutable copy
        amount = amount + 10;
        return amount;
    }

    public static void Main()
    {
        int price = 50;
        int updated = AddTenLocally(price);
        Console.WriteLine("returned={} price={}", updated, price); // returned=60 price=50
    }
}
