using System;

const int port = 8080;
int nextPort = port + 1;
// port = 9090; // Compile error CS0131: cannot assign to a constant

var endpoint = new Endpoint(port);
// endpoint.Port = 9090; // Compile error CS0191: readonly field cannot be assigned
Console.WriteLine($"{endpoint.Port} -> {nextPort}");

readonly struct Endpoint(int port)
{
    public readonly int Port = port;
}
