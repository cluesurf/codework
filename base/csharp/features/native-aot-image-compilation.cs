// Closed-world ahead-of-time NativeAOT image requiring no installed runtime:
// dotnet publish -c Release -p:PublishAot=true -o out && ./out/hello
using System;

Console.WriteLine("Hello, Ada!");
