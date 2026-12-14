using System;

static bool TryParsePort(string text, out int port)
{
    if (int.TryParse(text, out int parsed) && parsed is >= 1 and <= 65535)
    {
        port = parsed;
        return true;
    }
    port = 0;
    return false;
}

Console.WriteLine($"{TryParsePort("8080", out int okPort)}, {okPort}");
Console.WriteLine($"{TryParsePort("abc", out int badPort)}, {badPort}");
