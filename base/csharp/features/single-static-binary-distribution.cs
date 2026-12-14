// Publish a standalone statically linked executable on Linux musl with NativeAOT:
// dotnet publish -c Release -r linux-musl-x64 -p:PublishAot=true -p:StaticExecutable=true
// ldd ./hello -> not a dynamic executable
using System;

Console.WriteLine("Hello, Ada!");
