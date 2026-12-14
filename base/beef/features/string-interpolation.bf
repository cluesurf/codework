using System;

namespace Demo;

class Program
{
    static void FormatStatus(StringView name, int unreadCount, String outText)
    {
        outText.Append(scope $"Hello, {name} ({unreadCount} unread)");
    }

    public static void Main()
    {
        let status = scope String();
        FormatStatus("Ada", 3, status);
        Console.WriteLine(status); // Hello, Ada (3 unread)
    }
}
