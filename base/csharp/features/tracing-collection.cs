using System;

var head = new Node("head") { Next = new Node("middle") { Next = new Node("tail") } };
WeakReference<Node> weakOrphan = CreateOrphanCycle();
GC.Collect();
GC.WaitForPendingFinalizers();
Console.WriteLine($"tail={head.Next!.Next!.Value}, orphanAlive={weakOrphan.TryGetTarget(out _)}");

static WeakReference<Node> CreateOrphanCycle()
{
    var orphanA = new Node("a");
    var orphanB = new Node("b") { Next = orphanA };
    orphanA.Next = orphanB;
    return new WeakReference<Node>(orphanA);
}

sealed class Node(string value)
{
    public string Value { get; } = value;
    public Node? Next { get; set; }
}
