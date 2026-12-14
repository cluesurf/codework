using System;

Metrics defaults = default;
Console.WriteLine($"{defaults.Count}, {defaults.Ratio:F1}, {defaults.Active}, \"{defaults.Label ?? ""}\"");

struct Metrics
{
    public int Count;
    public double Ratio;
    public bool Active;
    public string? Label;
}
