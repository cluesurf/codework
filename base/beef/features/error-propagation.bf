using System;

namespace Demo;

class Program
{
    static Result<int, StringView> ParsePort(StringView raw)
    {
        if (int.Parse(raw) case .Ok(let port) && port >= 1 && port <= 65535)
            return .Ok(port);
        return .Err("invalid port");
    }

    static Result<int, StringView> CheckPrivileged(int port)
    {
        if (port < 1024)
            return .Err("privileged port");
        return .Ok(port);
    }

    static Result<int, StringView> OpenPort(StringView raw)
    {
        let port = Try!(ParsePort(raw));
        return CheckPrivileged(port);
    }

    public static void Main()
    {
        if (OpenPort("8080") case .Ok(let port))
            Console.WriteLine("Ok({})", port);
        if (OpenPort("80") case .Err(let reason))
            Console.WriteLine("Err({})", reason);
    }
}
