using System;

namespace Demo;

class Program
{
    static StringView DisplayName(StringView? nickname)
    {
        if (nickname == null)
            return "guest";
        return nickname.Value;
    }

    public static void Main()
    {
        StringView? nickname = null;
        Console.WriteLine(DisplayName(nickname)); // guest
        Console.WriteLine(DisplayName("Ada"));    // Ada
    }
}
