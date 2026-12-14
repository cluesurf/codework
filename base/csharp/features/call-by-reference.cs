using System;

static void SwapValues(ref int left, ref int right)
{
    (left, right) = (right, left);
}

int alpha = 10;
int beta = 25;
SwapValues(ref alpha, ref beta);
Console.WriteLine($"{alpha}, {beta}");
