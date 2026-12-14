using System;

namespace Demo;

struct Token
{
    public int Id;
}

class Program
{
    static T Largest<T>(T first, T second) where T : operator T <=> T
    {
        return ((first <=> second) > 0) ? first : second;
    }

    public static void Main()
    {
        Console.WriteLine(Largest(7, 12)); // 12
        Console.WriteLine(Largest(StringView("apple"), StringView("pear"))); // pear
        // Largest(Token(), Token()); // compile error: Token does not satisfy operator <=>
    }
}
