using System;

static int LineTotal(int unitPrice, int quantity) => unitPrice * quantity;

int total = LineTotal(15, 3);
Console.WriteLine(total);
