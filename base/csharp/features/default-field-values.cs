using System;

var options = new ServerOptions { Port = 9000 };
Console.WriteLine($"host={options.Host}, port={options.Port}, tls={options.Tls}");

struct ServerOptions
{
    public ServerOptions() { }
    public string Host { get; init; } = "localhost";
    public int Port { get; init; } = 8080;
    public bool Tls { get; init; } = false;
}
