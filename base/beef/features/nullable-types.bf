using System;

namespace Demo;

class Program
{
    static StringView? FindNick(int id)
    {
        return (id == 1) ? "ada" : null;
    }

    static int NickLength(int id)
    {
        if (let nick = FindNick(id))
            return nick.Length;
        return 0;
    }

    public static void Main()
    {
        Console.WriteLine(NickLength(1)); // 3
        Console.WriteLine(NickLength(9)); // 0
    }
}
