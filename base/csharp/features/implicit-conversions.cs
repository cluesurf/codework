using System;

static string WalkDistance(Meters distance) => $"{distance.Value}m";

Console.WriteLine(WalkDistance(5));
Console.WriteLine(WalkDistance(new Meters(12)));

readonly struct Meters(int value)
{
    public int Value { get; } = value;
    public static implicit operator Meters(int value) => new(value);
}
