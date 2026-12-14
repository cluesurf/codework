using System;

// C# allows shadowing across field, local, and parameter scopes.
Console.WriteLine(ShadowDemo.Compute());

static class ShadowDemo
{
    private const string value = "42";

    public static int Compute()
    {
        int value = int.Parse(ShadowDemo.value);
        return Scale(value);
    }

    private static int Scale(int value) => value * 2;
}
