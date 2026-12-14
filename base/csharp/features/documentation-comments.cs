using System;

Console.WriteLine(MathOperations.Double(6));

public static class MathOperations
{
    /// <summary>
    /// Doubles the supplied integer value.
    /// </summary>
    /// <param name="value">The integer to double.</param>
    /// <returns>The value multiplied by two.</returns>
    public static int Double(int value) => value * 2;
}
