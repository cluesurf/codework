using System;

namespace Demo;

class Program
{
    static void Connect(StringView host, int port, bool tls, String outUrl)
    {
        StringView scheme = tls ? "https" : "http";
        outUrl.AppendF("{}://{}:{}", scheme, host, port);
    }

    public static void Main()
    {
        let url = scope String();
        Connect(tls: true, port: 443, host: "example.com", outUrl: url);
        Console.WriteLine(url); // https://example.com:443
    }
}
