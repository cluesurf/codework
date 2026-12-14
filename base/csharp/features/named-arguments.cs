using System;

static string Connect(string host, int port, bool tls) =>
    $"{(tls ? "https" : "http")}://{host}:{port}";

string url = Connect(tls: true, port: 443, host: "example.com");
Console.WriteLine(url);
