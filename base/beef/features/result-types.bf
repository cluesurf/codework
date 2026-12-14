using System;

namespace Demo;

class Program
{
    static Result<int, StringView> ParsePort(StringView text)
    {
        if (int.Parse(text) case .Ok(let port))
        {
            if (port < 1 || port > 65535)
                return .Err("out of range");
            return .Ok(port);
        }
        return .Err("invalid port");
    }

    public static void Main()
    {
        StringView[3] samples = .("8080", "0", "abc");
        for (let sample in samples)
        {
            switch (ParsePort(sample))
            {
            case .Ok(let port): Console.WriteLine("Ok({})", port);
            case .Err(let msg): Console.WriteLine("Err({})", msg);
            }
        }
    }
}
