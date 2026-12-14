#nullable enable
using System;
using System.Linq;

var first = new Node("a", [1, 2]);
var second = new Node("a", [1, 2]);
var different = new Node("a", [1, 3]);

Console.WriteLine(first == second);
Console.WriteLine(first == different);

sealed record Node(string Label, int[] Items)
{
    public bool Equals(Node? other) =>
        other is not null && Label == other.Label && Items.SequenceEqual(other.Items);

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(Label);
        foreach (int item in Items) hash.Add(item);
        return hash.ToHashCode();
    }
}
