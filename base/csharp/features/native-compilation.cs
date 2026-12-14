// Compile ahead of time to a standalone native binary:
// dotnet publish -c Release -p:PublishAot=true && ./hello
using System;

Console.WriteLine("Hello, Ada!");
