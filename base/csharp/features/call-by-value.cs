using System;

static int AddTenLocally(int amount)
{
    amount = amount + 10;
    return amount;
}

int price = 50;
int updated = AddTenLocally(price);
Console.WriteLine($"returned={updated}, caller={price}");
