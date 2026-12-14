using System;

var (innerTotal, outerTotal) = BlockScopeDemo.Run();
Console.WriteLine($"({innerTotal}, {outerTotal})");

static class BlockScopeDemo
{
    private static readonly int total = 10;

    public static (int Inner, int Outer) Run()
    {
        int innerTotal;
        {
            int total = 25;
            innerTotal = total;
        }
        return (innerTotal, BlockScopeDemo.total);
    }
}
