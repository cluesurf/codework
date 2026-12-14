using System;

namespace Demo;

class Program
{
    static bool TryParsePort(StringView text, out int port)
    {
        if (int.Parse(text) case .Ok(let parsed))
        {
            port = parsed;
            return true;
        }

        port = 0;
        return false;
    }

    public static void Main()
    {
        int port;
        bool okValid = TryParsePort("8080", out port);
        Console.WriteLine("{} {}", okValid, port); // True 8080

        bool okInvalid = TryParsePort("abc", out port);
        Console.WriteLine("{} {}", okInvalid, port); // False 0
    }
}
