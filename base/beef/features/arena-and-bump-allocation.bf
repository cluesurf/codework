using System;

namespace Demo;

struct Node
{
    public int64 Id;
    public int64 Value;
    public this(int64 id, int64 value) { Id = id; Value = value; }
}

class Program
{
    static Node*[3] BuildTokens(BumpAllocator arena)
    {
        Node*[3] nodes = default;
        for (int i = 0; i < 3; i++)
            nodes[i] = new:arena Node(i + 1, (i + 1) * 10);
        return nodes;
    }

    public static void Main()
    {
        {
            BumpAllocator arena = scope .();
            let nodes = BuildTokens(arena);
            Console.WriteLine("values={},{},{} used={}",
                nodes[0].Value, nodes[1].Value, nodes[2].Value, arena.GetAllocSize());
        } // all 3 Node allocations reclaimed together in O(1) at scope exit
    }
}
