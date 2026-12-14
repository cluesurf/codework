// BeefProj.toml declares the native executable target:
// FileVersion = 1
// [Project]
// Name = "greet-cli"
// TargetType = "BeefConsoleApplication"
// StartupObject = "GreetCli.Program"
//
// Build natively: BeefBuild -config=Release
using System;

namespace GreetCli;

class Program
{
    public static int Main()
    {
        Console.WriteLine("Hello from greet-cli!");
        return 0;
    }
}
