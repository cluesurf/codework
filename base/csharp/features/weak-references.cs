#nullable enable
using System;
using System.Runtime.CompilerServices;

[MethodImpl(MethodImplOptions.NoInlining)]
static WeakReference<Node> CreateWeakNode()
{
    var strong = new Node("cache");
    var weakNode = new WeakReference<Node>(strong);
    Console.WriteLine(weakNode.TryGetTarget(out Node? alive) ? alive.Name : "none");
    GC.KeepAlive(strong);
    return weakNode;
}

WeakReference<Node> weakReference = CreateWeakNode();
GC.Collect();
GC.WaitForPendingFinalizers();
Console.WriteLine(weakReference.TryGetTarget(out Node? after) ? after.Name : "none");

sealed record Node(string Name);
